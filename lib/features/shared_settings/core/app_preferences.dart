import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

enum AppThemeChoice { light, dark, system }

class AppPreferences {
  AppPreferences._();

  static const _localeKey = 'app_locale';
  static const _themeKey = 'app_theme';
  static SharedPreferences? _preferences;

  static Future<void> load() async {
    final preferences = await _getPreferences();

    final languageCode = preferences.getString(_localeKey);
    AppLocaleController.current.value = Locale(
      languageCode == 'en' ? 'en' : 'ar',
    );

    final themeName = preferences.getString(_themeKey);
    AppThemeController.current.value = switch (themeName) {
      'dark' => AppThemeChoice.dark,
      'system' => AppThemeChoice.system,
      _ => AppThemeChoice.light,
    };
  }

  static Future<void> saveLocale(Locale locale) async {
    final preferences = await _getPreferences();
    await preferences.setString(_localeKey, locale.languageCode);
  }

  static Future<void> saveTheme(AppThemeChoice theme) async {
    final preferences = await _getPreferences();
    await preferences.setString(_themeKey, theme.name);
  }

  static Future<SharedPreferences> _getPreferences() async {
    return _preferences ??= await SharedPreferences.getInstance();
  }
}

class AppLocaleController {
  AppLocaleController._();

  static final ValueNotifier<Locale> current = ValueNotifier<Locale>(
    const Locale('ar'),
  );

  static Future<void> setLocale(Locale locale) async {
    if (locale.languageCode != 'ar' && locale.languageCode != 'en') {
      throw ArgumentError.value(
        locale,
        'locale',
        'Only Arabic and English are supported.',
      );
    }
    final normalizedLocale = Locale(locale.languageCode);
    current.value = normalizedLocale;
    await AppPreferences.saveLocale(normalizedLocale);
  }
}

class AppThemeController {
  AppThemeController._();

  static final ValueNotifier<AppThemeChoice> current =
      ValueNotifier<AppThemeChoice>(AppThemeChoice.light);

  static Future<void> setTheme(AppThemeChoice theme) async {
    current.value = theme;
    await AppPreferences.saveTheme(theme);
  }
}
