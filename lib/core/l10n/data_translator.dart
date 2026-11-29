import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/l10n/app_localizations.dart';

/// Translates the English values that are stored in Supabase (categories,
/// divisions, cities, countries, time slots, statuses) at display time.
///
/// Nothing is changed in the database and no query is touched: the raw value
/// is still what is sent to / read from Supabase. Only the text the user sees
/// is translated. A value that is not known here is shown exactly as stored,
/// so new rows added later in Supabase never break the screen.
class DataTranslator {
  DataTranslator._();

  static String _norm(String v) =>
      v.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');

  static final Map<String, String Function(AppLocalizations)> _table = {
    // categories
    'plumbing': (l) => l.dbCatPlumbing,
    'home appliance maintenance': (l) => l.dbCatAppliances,
    'painting': (l) => l.dbCatPainting,
    'carpentry': (l) => l.dbCatCarpentry,
    'electrical': (l) => l.dbCatElectrical,
    'air conditioning': (l) => l.dbCatAirConditioning,
    // divisions
    'water leaks': (l) => l.dbDivWaterLeaks,
    'clogged drains': (l) => l.dbDivCloggedDrains,
    'broken pipes': (l) => l.dbDivBrokenPipes,
    'toilets': (l) => l.dbDivToilets,
    'washing machines': (l) => l.dbDivWashingMachines,
    'refrigerators': (l) => l.dbDivRefrigerators,
    'gas stoves': (l) => l.dbDivGasStoves,
    'water heaters': (l) => l.dbDivWaterHeaters,
    'microwaves': (l) => l.dbDivMicrowaves,
    'wall painting': (l) => l.dbDivWallPainting,
    'ceiling painting': (l) => l.dbDivCeilingPainting,
    'exterior painting': (l) => l.dbDivExteriorPainting,
    'wallpaper installation': (l) => l.dbDivWallpaper,
    'furniture repair': (l) => l.dbDivFurnitureRepair,
    'door installation': (l) => l.dbDivDoorInstallation,
    'window repair': (l) => l.dbDivWindowRepair,
    'cabinet making': (l) => l.dbDivCabinetMaking,
    'wiring installation': (l) => l.dbDivWiring,
    'electrical repairs': (l) => l.dbDivElectricalRepairs,
    'lighting installation': (l) => l.dbDivLighting,
    'socket repairs': (l) => l.dbDivSocketRepairs,
    'circuit breaker maintenance': (l) => l.dbDivCircuitBreaker,
    'ac installation': (l) => l.dbDivAcInstallation,
    'maintenance': (l) => l.dbDivMaintenance,
    'gas refilling': (l) => l.dbDivGasRefilling,
    'filter cleaning': (l) => l.dbDivFilterCleaning,
    // cities / countries
    'cairo': (l) => l.dbCityCairo,
    'new york': (l) => l.dbCityNewYork,
    'egypt': (l) => l.dbCountryEgypt,
    'united states of america': (l) => l.dbCountryUsa,
    // fallback titles
    'service request': (l) => l.serviceRequestDefault,
    'طلب خدمة': (l) => l.serviceRequestDefault,
    // user types
    'client': (l) => l.dbUserClient,
    'provider': (l) => l.dbUserProvider,
    'admin': (l) => l.dbUserAdmin,
  };

  /// Category / division / city / country / user type name.
  static String name(String? raw) {
    if (raw == null) return '';
    final fn = _table[_norm(raw)];
    return fn == null ? raw : fn(appL10n);
  }

  /// A comma separated list such as the `divisions` column.
  static String list(String? raw) {
    if (raw == null || raw.trim().isEmpty) return raw ?? '';
    final sep = isArabicNow ? '، ' : ', ';
    return raw
        .split(RegExp(r'\s*[,،]\s*'))
        .where((e) => e.trim().isNotEmpty)
        .map((e) => name(e.replaceAll(RegExp(r'\.$'), '')))
        .join(sep);
  }

  /// Text such as `Plumbing • Water leaks` (parts joined by a bullet).
  static String joined(String? raw) {
    if (raw == null || raw.isEmpty) return raw ?? '';
    return raw.split(' • ').map(name).join(' • ');
  }

  /// Visit time slot. Stored in Supabase as Arabic text such as `٩–١١ صباحًا`.
  /// English: `9–11 AM`. The stored value itself is never changed.
  static String timeSlot(String? raw) {
    if (raw == null || raw.trim().isEmpty) return raw ?? '';
    final l = appL10n;
    final latin = _toLatinDigits(raw);
    final m = RegExp(r'(\d+)\s*[–-]\s*(\d+)\s*(\S+)?').firstMatch(latin);
    if (m == null) return raw;
    final period = m.group(3) ?? '';
    final String label;
    if (period.contains('صباح') || period.toLowerCase() == 'am') {
      label = l.periodMorning;
    } else if (period.contains('ظهر')) {
      label = l.periodNoon;
    } else if (period.contains('مساء') || period.toLowerCase() == 'pm') {
      label = l.periodEvening;
    } else {
      label = period;
    }
    final a = _digits(m.group(1)!);
    final b = _digits(m.group(2)!);
    return '$a–$b $label'.trim();
  }

  /// "from 4 to 6 PM" sentence used inside the tracking card.
  static String timeSlotSentence(String? raw) {
    if (raw == null || raw.trim().isEmpty) return raw ?? '';
    final label = timeSlot(raw);
    final m = RegExp(r'^(\S+)–(\S+)\s*(.*)$').firstMatch(label);
    if (m == null) return label;
    return appL10n.timeSlotFromTo(m.group(1)!, m.group(2)!, m.group(3)!.trim());
  }

  static String _digits(String v) => isArabicNow ? _toArabicDigits(v) : v;

  static String _toLatinDigits(String v) {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    final b = StringBuffer();
    for (final ch in v.split('')) {
      final i = ar.indexOf(ch);
      b.write(i == -1 ? ch : '$i');
    }
    return b.toString();
  }

  static String _toArabicDigits(String v) {
    const ar = '٠١٢٣٤٥٦٧٨٩';
    final b = StringBuffer();
    for (final ch in v.split('')) {
      final i = '0123456789'.indexOf(ch);
      b.write(i == -1 ? ch : ar[i]);
    }
    return b.toString();
  }

  /// Order status (`pending`, `accepted`, ...).
  static String status(String? raw) {
    final l = appL10n;
    switch ((raw ?? '').trim().toLowerCase()) {
      case 'pending':
        return l.statusPending;
      case 'accepted':
        return l.statusAccepted;
      case 'in_progress':
        return l.statusInProgress;
      case 'completed':
        return l.statusCompleted;
      case 'cancelled':
      case 'canceled':
        return l.statusCancelled;
      default:
        return l.statusUnknown;
    }
  }
}
