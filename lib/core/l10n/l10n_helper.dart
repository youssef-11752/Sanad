import 'package:flutter/widgets.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart';
import 'package:sanad/l10n/app_localizations.dart';

/// Short access to the translations inside widgets: `context.l10n.loginTitle`.
extension SanadL10nContext on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;

  /// True when the app is currently shown in Arabic.
  bool get isArabic => Localizations.localeOf(this).languageCode == 'ar';
}

/// Translations for code that has no BuildContext (validators, repositories,
/// providers). It always follows the language chosen in the settings button.
AppLocalizations get appL10n =>
    lookupAppLocalizations(AppLocaleController.current.value);

/// True when the language chosen in the settings is Arabic.
bool get isArabicNow => AppLocaleController.current.value.languageCode == 'ar';
