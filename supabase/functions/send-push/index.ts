// Supabase Edge Function: send-push
//
// Called by the database trigger `notifications_push` every time a row is
// inserted into `notifications`. It finds the phones (FCM tokens) of that user
// and sends the notification through Firebase Cloud Messaging (HTTP v1).
//
// Secrets (supabase secrets set ...):
//   FIREBASE_SERVICE_ACCOUNT : the whole service-account JSON from Firebase
//   WEBHOOK_SECRET           : same text as in supabase_push.sql
// SUPABASE_URL and SUPABASE_SERVICE_ROLE_KEY are added by Supabase itself.
//
// Deploy with:  supabase functions deploy send-push --no-verify-jwt
// (the caller is the database, not a signed-in user, so the secret header
// replaces the JWT check)

import { createClient } from "npm:@supabase/supabase-js@2";
import { SignJWT, importPKCS8 } from "npm:jose@5";

type Lang = "ar" | "en";

type NotificationRow = {
  id: string;
  user_id: string;
  type: string;
  order_id: string | null;
  data: Record<string, unknown> | null;
};

// Types that must NOT send a phone notification (they still appear in the app).
// Example: new Set(["order_placed"]) if you do not want the client to get a
// phone notification for the request he has just sent himself.
const SKIP_PUSH_TYPES = new Set<string>([]);

// ---------------------------------------------------------------- text
// Keep the wording the same as lib/features/notifications/notification_texts.dart
function buildText(lang: Lang, row: NotificationRow): { title: string; body: string } {
  const ar = lang === "ar";
  const t = (a: string, e: string) => (ar ? a : e);
  const field = (key: string) => String(row.data?.[key] ?? "").trim();

  const service = field("service_title");
  const code = field("request_code");
  const provider = field("provider_name") || t("الفني", "The technician");
  const client = field("client_name") || t("العميل", "The client");
  const svc = service || t("الخدمة", "the service");
  const withCode = code ? t(` رقم ${code}`, ` #${code}`) : "";
  const req = t(`طلب ${svc}${withCode}`, `${svc} request${withCode}`);

  switch (row.type) {
    case "order_placed":
      return {
        title: t("تم إرسال طلبك", "Request sent"),
        body: t(`تم إرسال ${req} وهو بانتظار موافقة ${provider}.`,
          `Your ${req} was sent and is waiting for ${provider} to accept.`),
      };
    case "new_order":
      return {
        title: t("طلب جديد", "New request"),
        body: t(`${client} طلب خدمة ${svc}${withCode}.`, `${client} requested ${svc}${withCode}.`),
      };
    case "order_accepted":
      return {
        title: t("تم قبول طلبك", "Request accepted"),
        body: t(`وافق ${provider} على ${req}.`, `${provider} accepted your ${req}.`),
      };
    case "order_in_progress":
      return {
        title: t("بدأ تنفيذ طلبك", "Work has started"),
        body: t(`بدأ ${provider} تنفيذ ${req}.`, `${provider} started working on your ${req}.`),
      };
    case "order_completed":
      return {
        title: t("تم إكمال طلبك", "Request completed"),
        body: t(`تم إكمال ${req}. شكرًا لاستخدامك سند.`,
          `Your ${req} is complete. Thanks for using Sanad.`),
      };
    case "order_cancelled_by_client":
      return {
        title: t("تم إلغاء الطلب", "Request cancelled"),
        body: t(`ألغى ${client} ${req}.`, `${client} cancelled the ${req}.`),
      };
    case "order_cancelled_by_provider":
      return {
        title: t("تم إلغاء طلبك", "Your request was cancelled"),
        body: t(`ألغى ${provider} ${req}.`, `${provider} cancelled your ${req}.`),
      };
    case "device_login_attempt": {
      const device = field("device_name") || t("جهاز جديد", "a new device");
      return {
        title: t("محاولة تسجيل دخول جديدة", "New sign-in attempt"),
        body: t(
          `محاولة تسجيل دخول إلى حسابك من ${device}. إذا لم تكن أنت، ارفض الطلب من جهازك الموثوق.`,
          `A sign-in to your account was attempted from ${device}. If it was not you, deny the request on your trusted device.`,
        ),
      };
    }
    default:
      return {
        title: t("تحديث جديد", "New update"),
        body: t("لديك تحديث جديد على طلبك.", "You have a new update on your request."),
      };
  }
}

// ------------------------------------------------------- Firebase access token
type ServiceAccount = { project_id: string; client_email: string; private_key: string };

let cachedToken: { value: string; expiresAt: number } | null = null;

async function getAccessToken(sa: ServiceAccount): Promise<string> {
  const now = Math.floor(Date.now() / 1000);
  if (cachedToken && cachedToken.expiresAt - 60 > now) return cachedToken.value;

  const key = await importPKCS8(sa.private_key, "RS256");
  const assertion = await new SignJWT({ scope: "https://www.googleapis.com/auth/firebase.messaging" })
    .setProtectedHeader({ alg: "RS256", typ: "JWT" })
    .setIssuer(sa.client_email)
    .setSubject(sa.client_email)
    .setAudience("https://oauth2.googleapis.com/token")
    .setIssuedAt(now)
    .setExpirationTime(now + 3600)
    .sign(key);

  const res = await fetch("https://oauth2.googleapis.com/token", {
    method: "POST",
    headers: { "Content-Type": "application/x-www-form-urlencoded" },
    body: new URLSearchParams({
      grant_type: "urn:ietf:params:oauth:grant-type:jwt-bearer",
      assertion,
    }),
  });
  const json = await res.json();
  if (!res.ok || !json.access_token) {
    throw new Error(`Google token error: ${JSON.stringify(json)}`);
  }
  cachedToken = { value: json.access_token, expiresAt: now + (json.expires_in ?? 3600) };
  return cachedToken.value;
}

// ------------------------------------------------------------------ handler
Deno.serve(async (req) => {
  try {
    const secret = Deno.env.get("WEBHOOK_SECRET") ?? "";
    if (!secret || req.headers.get("x-webhook-secret") !== secret) {
      return new Response("unauthorized", { status: 401 });
    }

    const payload = await req.json();
    const row = (payload.record ?? payload) as NotificationRow;
    if (!row?.user_id || !row?.type) {
      return new Response("bad payload", { status: 400 });
    }
    if (SKIP_PUSH_TYPES.has(row.type)) {
      return Response.json({ sent: 0, skipped: true });
    }

    const rawAccount = Deno.env.get("FIREBASE_SERVICE_ACCOUNT");
    if (!rawAccount) return new Response("FIREBASE_SERVICE_ACCOUNT is not set", { status: 500 });
    const sa = JSON.parse(rawAccount) as ServiceAccount;

    const supabase = createClient(
      Deno.env.get("SUPABASE_URL")!,
      Deno.env.get("SUPABASE_SERVICE_ROLE_KEY")!,
    );

    const { data: devices, error } = await supabase
      .from("device_tokens")
      .select("token, locale")
      .eq("user_id", row.user_id);
    if (error) throw error;
    if (!devices || devices.length === 0) return Response.json({ sent: 0, devices: 0 });

    const accessToken = await getAccessToken(sa);
    const url = `https://fcm.googleapis.com/v1/projects/${sa.project_id}/messages:send`;

    let sent = 0;
    const deadTokens: string[] = [];

    await Promise.all(devices.map(async (device) => {
      const lang: Lang = device.locale === "en" ? "en" : "ar";
      const { title, body } = buildText(lang, row);

      const res = await fetch(url, {
        method: "POST",
        headers: {
          Authorization: `Bearer ${accessToken}`,
          "Content-Type": "application/json",
        },
        body: JSON.stringify({
          message: {
            token: device.token,
            notification: { title, body },
            // FCM data values must be strings
            data: {
              type: row.type,
              order_id: row.order_id ?? "",
              notification_id: row.id,
            },
            android: { priority: "HIGH", notification: { sound: "default" } },
            apns: { payload: { aps: { sound: "default" } } },
          },
        }),
      });

      if (res.ok) {
        sent++;
        return;
      }
      const failure = await res.json().catch(() => ({}));
      const code = failure?.error?.details?.find?.((d: { errorCode?: string }) => d.errorCode)?.errorCode;
      // the app was uninstalled / the token expired: forget this phone
      if (res.status === 404 || code === "UNREGISTERED") {
        deadTokens.push(device.token);
      } else {
        console.error("FCM error", res.status, JSON.stringify(failure));
      }
    }));

    if (deadTokens.length > 0) {
      await supabase.from("device_tokens").delete().in("token", deadTokens);
    }

    return Response.json({ sent, devices: devices.length, removed: deadTokens.length });
  } catch (e) {
    console.error("send-push failed", e);
    return new Response(String(e), { status: 500 });
  }
});
