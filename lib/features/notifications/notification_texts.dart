import 'package:flutter/widgets.dart';
import 'package:sanad/features/notifications/data/model/app_notification.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart'
    show AppLocaleController;

/// Every text of the notifications feature (screen + notification messages).
///
/// Kept in one small file on purpose: the settings module has its own
/// generated l10n, so adding strings there would need `flutter gen-l10n` in two
/// places. The wording here must stay the same as the Edge Function
/// (supabase/functions/send-push/index.ts) so the phone notification and the
/// in-app notification read the same.
class NotificationTexts {
  const NotificationTexts._(this.isArabic);

  final bool isArabic;

  /// Follows the language of the widget tree (use inside screens).
  factory NotificationTexts.of(BuildContext context) =>
      NotificationTexts._(Localizations.localeOf(context).languageCode == 'ar');

  /// Follows the language chosen in Settings (use outside screens).
  factory NotificationTexts.current() => NotificationTexts._(
    AppLocaleController.current.value.languageCode == 'ar',
  );

  String _t(String ar, String en) => isArabic ? ar : en;

  // ---------------------------------------------------------------- screen
  String get screenTitle => _t('الإشعارات', 'Notifications');
  String get back => _t('رجوع', 'Back');
  String get markAllRead => _t('تحديد الكل كمقروء', 'Mark all as read');
  String get delete => _t('حذف الإشعار', 'Delete notification');
  String get deleteFailed => _t(
    'تعذر حذف الإشعار. حاول مرة أخرى.',
    'Could not delete the notification. Try again.',
  );
  String get newLabel => _t('جديد', 'New');
  String get view => _t('عرض', 'View');
  String get retry => _t('إعادة المحاولة', 'Try again');

  String get pushTitle => _t('إشعارات الهاتف', 'Phone notifications');
  String get pushSubtitle => _t(
    'يصلك تنبيه بتحديثات طلباتك حتى لو كان التطبيق مغلقًا',
    'Get order updates even when the app is closed',
  );
  String get pushDenied => _t(
    'الإشعارات محظورة من إعدادات الهاتف. فعّلها لتطبيق سند ثم أعد المحاولة.',
    'Notifications are blocked in your phone settings. Turn them on for Sanad, then try again.',
  );
  String get pushUnavailable => _t(
    'إشعارات الهاتف غير متاحة على هذا الجهاز حاليًا.',
    'Phone notifications are not available on this device right now.',
  );

  String get emptyTitle => _t('لا توجد إشعارات بعد', 'No notifications yet');
  String get emptySubtitle => _t(
    'ستظهر هنا تحديثات طلباتك فور حدوثها.',
    'Updates about your requests will show up here as they happen.',
  );
  String get errorTitle =>
      _t('تعذر تحميل الإشعارات', "Couldn't load notifications");
  String get errorSubtitle => _t(
    'تأكد من الاتصال بالإنترنت ثم حاول مرة أخرى.',
    'Check your connection and try again.',
  );

  /// Subtitle of the "Notifications" tile in the settings page.
  String tileSubtitle(int unread) {
    if (isArabic) {
      if (unread <= 0) return 'لا توجد إشعارات جديدة';
      if (unread == 1) return 'إشعار جديد واحد';
      if (unread == 2) return 'إشعاران جديدان';
      if (unread <= 10) return '${_digits(unread)} إشعارات جديدة';
      return '${_digits(unread)} إشعارًا جديدًا';
    }
    if (unread <= 0) return 'No new notifications';
    if (unread == 1) return '1 new notification';
    return '$unread new notifications';
  }

  String timeAgo(DateTime time) {
    final diff = DateTime.now().difference(time);
    if (diff.inMinutes < 1) return _t('الآن', 'Just now');
    if (diff.inMinutes < 60) {
      return _t(
        'منذ ${_digits(diff.inMinutes)} د',
        '${diff.inMinutes} min ago',
      );
    }
    if (diff.inHours < 24) {
      return _t('منذ ${_digits(diff.inHours)} س', '${diff.inHours} h ago');
    }
    if (diff.inDays < 7) {
      return _t('منذ ${_digits(diff.inDays)} يوم', '${diff.inDays} d ago');
    }
    final d = time.day.toString().padLeft(2, '0');
    final m = time.month.toString().padLeft(2, '0');
    return _digits('$d/$m/${time.year}');
  }

  // -------------------------------------------------------- notification text
  String title(AppNotification n) {
    switch (n.type) {
      case 'order_placed':
        return _t('تم إرسال طلبك', 'Request sent');
      case 'new_order':
        return _t('طلب جديد', 'New request');
      case 'order_accepted':
        return _t('تم قبول طلبك', 'Request accepted');
      case 'order_in_progress':
        return _t('بدأ تنفيذ طلبك', 'Work has started');
      case 'order_completed':
        return _t('تم إكمال طلبك', 'Request completed');
      case 'order_cancelled_by_client':
        return _t('تم إلغاء الطلب', 'Request cancelled');
      case 'order_cancelled_by_provider':
        return _t('تم إلغاء طلبك', 'Your request was cancelled');
      case 'device_login_attempt':
        return _t('محاولة تسجيل دخول جديدة', 'New sign-in attempt');
      default:
        return _t('تحديث جديد', 'New update');
    }
  }

  String body(AppNotification n) {
    String field(String key) => (n.data[key] ?? '').toString().trim();

    final service = field('service_title');
    final code = field('request_code');
    final provider = field('provider_name').isEmpty
        ? _t('الفني', 'The technician')
        : field('provider_name');
    final client = field('client_name').isEmpty
        ? _t('العميل', 'The client')
        : field('client_name');
    final svc = service.isEmpty ? _t('الخدمة', 'the service') : service;
    final withCode = code.isEmpty ? '' : _t(' رقم $code', ' #$code');
    final req = _t('طلب $svc$withCode', '$svc request$withCode');

    switch (n.type) {
      case 'order_placed':
        return _t(
          'تم إرسال $req وهو بانتظار موافقة $provider.',
          'Your $req was sent and is waiting for $provider to accept.',
        );
      case 'new_order':
        return _t(
          '$client طلب خدمة $svc$withCode.',
          '$client requested $svc$withCode.',
        );
      case 'order_accepted':
        return _t('وافق $provider على $req.', '$provider accepted your $req.');
      case 'order_in_progress':
        return _t(
          'بدأ $provider تنفيذ $req.',
          '$provider started working on your $req.',
        );
      case 'order_completed':
        return _t(
          'تم إكمال $req. شكرًا لاستخدامك سند.',
          'Your $req is complete. Thanks for using Sanad.',
        );
      case 'order_cancelled_by_client':
        return _t('ألغى $client $req.', '$client cancelled the $req.');
      case 'order_cancelled_by_provider':
        return _t('ألغى $provider $req.', '$provider cancelled your $req.');
      case 'device_login_attempt':
        final device = field('device_name').isEmpty
            ? _t('جهاز جديد', 'a new device')
            : field('device_name');
        return _t(
          'محاولة تسجيل دخول إلى حسابك من $device. إذا لم تكن أنت، ارفض الطلب من جهازك الموثوق.',
          'A sign-in to your account was attempted from $device. If it was not you, deny the request on your trusted device.',
        );
      default:
        return _t(
          'لديك تحديث جديد على طلبك.',
          'You have a new update on your request.',
        );
    }
  }

  String _digits(Object value) {
    if (!isArabic) return value.toString();
    const latin = '0123456789';
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    final out = StringBuffer();
    for (final ch in value.toString().split('')) {
      final i = latin.indexOf(ch);
      out.write(i == -1 ? ch : arabic[i]);
    }
    return out.toString();
  }
}
