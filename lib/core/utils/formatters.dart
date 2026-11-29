const _arabicDigits = ['٠', '١', '٢', '٣', '٤', '٥', '٦', '٧', '٨', '٩'];

const _weekdays = [
  'الاثنين',
  'الثلاثاء',
  'الأربعاء',
  'الخميس',
  'الجمعة',
  'السبت',
  'الأحد',
];

const _englishWeekdays = [
  'Monday',
  'Tuesday',
  'Wednesday',
  'Thursday',
  'Friday',
  'Saturday',
  'Sunday',
];

const _months = [
  'يناير',
  'فبراير',
  'مارس',
  'أبريل',
  'مايو',
  'يونيو',
  'يوليو',
  'أغسطس',
  'سبتمبر',
  'أكتوبر',
  'نوفمبر',
  'ديسمبر',
];

const _englishMonths = [
  'January',
  'February',
  'March',
  'April',
  'May',
  'June',
  'July',
  'August',
  'September',
  'October',
  'November',
  'December',
];

String toArabicDigits(Object? value) {
  final text = value?.toString() ?? '';
  return text.replaceAllMapped(
    RegExp(r'[0-9]'),
    (m) => _arabicDigits[int.parse(m[0]!)],
  );
}

String formatDigits(Object? value, {String locale = 'ar'}) {
  final text = value?.toString() ?? '';
  return locale.startsWith('ar') ? toArabicDigits(text) : text;
}

DateTime? parseDate(dynamic value) {
  if (value == null) return null;
  return DateTime.parse(value as String).toLocal();
}

String shortCode(String id) {
  final clean = id.replaceAll('-', '');
  final end = clean.length < 4 ? clean.length : 4;
  return 'SN-${clean.substring(0, end).toUpperCase()}';
}

String firstNameOrFallback(String fullName, {required String fallback}) {
  final trimmed = fullName.trim();
  return trimmed.isEmpty ? fallback : trimmed.split(' ').first;
}

bool _isArabic(String locale) => locale.startsWith('ar');

String _period(int hour, String locale) {
  if (!_isArabic(locale)) return hour < 12 ? 'AM' : 'PM';
  if (hour < 12) return 'صباحًا';
  if (hour < 15) return 'ظهرًا';
  return 'مساءً';
}

int _h12(int hour) {
  final h = hour % 12;
  return h == 0 ? 12 : h;
}

String formatDay(DateTime d, {String locale = 'ar'}) {
  final weekday = _isArabic(locale)
      ? _weekdays[d.weekday - 1]
      : _englishWeekdays[d.weekday - 1];
  final month = _isArabic(locale)
      ? _months[d.month - 1]
      : _englishMonths[d.month - 1];
  final day = formatDigits(d.day, locale: locale);
  return _isArabic(locale) ? '$weekday $day $month' : '$weekday, $month $day';
}

String formatDayWithYear(DateTime d, {String locale = 'ar'}) =>
    '${formatDay(d, locale: locale)} ${formatDigits(d.year, locale: locale)}';

String formatDayMonth(DateTime d, {String locale = 'ar'}) {
  final month = _isArabic(locale)
      ? _months[d.month - 1]
      : _englishMonths[d.month - 1];
  final day = formatDigits(d.day, locale: locale);
  return _isArabic(locale) ? '$day $month' : '$month $day';
}

String formatDate(DateTime d, {String locale = 'ar'}) => _isArabic(locale)
    ? '${formatDayMonth(d, locale: locale)} ${formatDigits(d.year, locale: locale)}'
    : '${formatDayMonth(d, locale: locale)}, ${formatDigits(d.year, locale: locale)}';

String formatTimeWindow(DateTime start, {int hours = 2, String locale = 'ar'}) {
  final end = start.add(Duration(hours: hours));
  final startTime = formatDigits(_h12(start.hour), locale: locale);
  final endTime = formatDigits(_h12(end.hour), locale: locale);
  final startPeriod = _period(start.hour, locale);
  final endPeriod = _period(end.hour, locale);
  if (startPeriod == endPeriod) return '$startTime–$endTime $endPeriod';
  return '$startTime $startPeriod–$endTime $endPeriod';
}

String formatTimeWindowSpoken(
  DateTime start, {
  int hours = 2,
  String locale = 'ar',
}) {
  final end = start.add(Duration(hours: hours));
  final startTime = formatDigits(_h12(start.hour), locale: locale);
  final endTime = formatDigits(_h12(end.hour), locale: locale);
  final startPeriod = _period(start.hour, locale);
  final endPeriod = _period(end.hour, locale);
  if (_isArabic(locale)) {
    if (startPeriod == endPeriod) return 'من $startTime لـ$endTime $endPeriod';
    return 'من $startTime $startPeriod لـ$endTime $endPeriod';
  }
  if (startPeriod == endPeriod) return 'from $startTime to $endTime $endPeriod';
  return 'from $startTime $startPeriod to $endTime $endPeriod';
}

String formatReceived(DateTime d, {String locale = 'ar'}) {
  final minutes = formatDigits(
    d.minute.toString().padLeft(2, '0'),
    locale: locale,
  );
  if (_isArabic(locale)) {
    final suffix = d.hour < 12 ? 'ص' : 'م';
    return '${formatDayMonth(d, locale: locale)}، ${formatDigits(_h12(d.hour), locale: locale)}:$minutes $suffix';
  }
  final suffix = _period(d.hour, locale);
  return '${formatDayMonth(d, locale: locale)}, ${_h12(d.hour)}:$minutes $suffix';
}

String formatMoney(String? raw, {String locale = 'ar'}) {
  if (raw == null || raw.trim().isEmpty) return '—';
  final n = num.tryParse(raw.trim());
  if (n == null) return formatDigits(raw, locale: locale);
  return formatDigits(n == n.truncate() ? n.toInt() : n, locale: locale);
}

String formatVisitTime(
  DateTime? date, {
  required String locale,
  required String missingDate,
  bool includeYear = false,
}) {
  if (date == null) return missingDate;
  final day = includeYear
      ? formatDayWithYear(date, locale: locale)
      : formatDay(date, locale: locale);
  return '$day • ${formatTimeWindow(date, locale: locale)}';
}
