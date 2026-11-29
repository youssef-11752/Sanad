import 'package:sanad/core/l10n/l10n_helper.dart';

/// Digit / date / money helpers used by the request screens.
///
/// They follow the language chosen in the settings button: Arabic shows
/// Arabic-Indic digits and Arabic month / day names, English shows Latin
/// digits and English names. The function names are unchanged on purpose so
/// no screen that calls them has to change.
const _latin = '0123456789';
const _arabic = '٠١٢٣٤٥٦٧٨٩';

String ar(Object value) {
  if (!isArabicNow) return value.toString();
  final buffer = StringBuffer();
  for (final ch in value.toString().split('')) {
    final i = _latin.indexOf(ch);
    buffer.write(i == -1 ? ch : _arabic[i]);
  }
  return buffer.toString();
}

/// 1 = January ... 12 = December
String monthName(int month) {
  final l = appL10n;
  switch (month) {
    case 1: return l.month1;
    case 2: return l.month2;
    case 3: return l.month3;
    case 4: return l.month4;
    case 5: return l.month5;
    case 6: return l.month6;
    case 7: return l.month7;
    case 8: return l.month8;
    case 9: return l.month9;
    case 10: return l.month10;
    case 11: return l.month11;
    default: return l.month12;
  }
}

/// DateTime.weekday: 1 = Monday ... 7 = Sunday
String weekdayName(int weekday) {
  final l = appL10n;
  switch (weekday) {
    case 1: return l.weekday1;
    case 2: return l.weekday2;
    case 3: return l.weekday3;
    case 4: return l.weekday4;
    case 5: return l.weekday5;
    case 6: return l.weekday6;
    default: return l.weekday7;
  }
}

String formatDate(DateTime d) =>
    '${ar(d.day)} ${monthName(d.month)} ${ar(d.year)}';

String formatDateWithDay(DateTime d) =>
    '${weekdayName(d.weekday)} ${formatDate(d)}';

String formatMoney(num v) => appL10n.moneyAmount(
      ar(v % 1 == 0 ? v.toInt() : v.toStringAsFixed(2)),
    );

String formatRating(double v) {
  final s = ar(v.toStringAsFixed(1));
  return isArabicNow ? s.replaceAll('.', '٫') : s;
}
