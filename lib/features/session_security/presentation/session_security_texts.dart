import 'package:flutter/widgets.dart';

class SessionSecurityTexts {
  const SessionSecurityTexts._(this.isArabic);

  final bool isArabic;

  factory SessionSecurityTexts.of(BuildContext context) =>
      SessionSecurityTexts._(
        Localizations.localeOf(context).languageCode == 'ar',
      );

  String _t(String ar, String en) => isArabic ? ar : en;

  String get checking => _t(
    'جارٍ التحقق من الجهاز...',
    'Verifying this device...',
  );
  String get waiting => _t(
    'تم إرسال طلب موافقة إلى جهاز موثوق. وافق عليه خلال دقيقة للسماح بتسجيل الدخول.',
    'An approval request was sent to a trusted device. Approve it within one minute to continue.',
  );
  String get verificationFailed => _t(
    'تعذر التحقق من الجهاز. تأكد من الاتصال وحاول مرة أخرى.',
    'Could not verify this device. Check your connection and try again.',
  );
  String get retry => _t('إعادة المحاولة', 'Try again');
  String get signOut => _t('تسجيل الخروج', 'Sign out');
  String get requestTitle => _t(
    'محاولة تسجيل دخول من جهاز جديد',
    'New device sign-in attempt',
  );
  String requestBody(String deviceName) => _t(
    'هناك محاولة لتسجيل الدخول إلى حسابك من $deviceName. هل هذه محاولتك؟',
    'Someone is trying to sign in to your account from $deviceName. Is this you?',
  );
  String get approve => _t('نعم، أنا', 'Yes, it is me');
  String get deny => _t('رفض وتسجيل خروج الجهاز', 'Deny and sign out device');
  String get responseFailed => _t(
    'تعذر إرسال ردك. حاول مرة أخرى قبل انتهاء المهلة.',
    'Your response could not be sent. Try again before it expires.',
  );
  String get expired => _t(
    'انتهت مهلة طلب تسجيل الدخول.',
    'The sign-in request has expired.',
  );
  String secondsRemaining(int seconds) => _t(
    'متبقي ${_arabicDigits(seconds)} ثانية',
    '$seconds seconds remaining',
  );

  String _arabicDigits(int value) {
    const latin = '0123456789';
    const arabic = '٠١٢٣٤٥٦٧٨٩';
    return value
        .toString()
        .split('')
        .map((digit) {
          final index = latin.indexOf(digit);
          return index == -1 ? digit : arabic[index];
        })
        .join();
  }
}
