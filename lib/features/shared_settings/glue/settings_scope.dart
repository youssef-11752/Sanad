import 'dart:async';

import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart';
import 'package:sanad/features/shared_settings/shared/l10n/app_localization_setup.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

/// Wraps settings screens with their own language, theme and snackbars while
/// keeping their navigation inside the settings scope.
///
/// Why a nested Navigator: every settings sub screen is opened with
/// Navigator.push. If that went to the app's root navigator, the new screen
/// would sit outside this widget and lose the language / theme below. A
/// nested navigator keeps those screens inside the scope.
class SettingsScope extends StatefulWidget {
  const SettingsScope({super.key, required this.child});

  final Widget child;

  @override
  State<SettingsScope> createState() => _SettingsScopeState();
}

class _SettingsScopeState extends State<SettingsScope> {
  final GlobalKey<NavigatorState> _navigatorKey = GlobalKey<NavigatorState>();

  @override
  void initState() {
    super.initState();
    // Read the saved language / theme once. If storage is not available we
    // just keep the defaults (Arabic + light).
    unawaited(AppPreferences.load().then((_) {}, onError: (_) {}));
  }

  bool _isDark(BuildContext context, AppThemeChoice choice) {
    switch (choice) {
      case AppThemeChoice.dark:
        return true;
      case AppThemeChoice.light:
        return false;
      case AppThemeChoice.system:
        return MediaQuery.platformBrightnessOf(context) == Brightness.dark;
    }
  }

  // The settings themes have no font, so Cairo (the app font) is added here
  // instead of editing app_colors.dart.
  ThemeData _themeFor(bool dark) {
    final base = dark ? AppColors.darkTheme : AppColors.lightTheme;
    return base.copyWith(
      textTheme: base.textTheme.apply(fontFamily: 'Cairo'),
      primaryTextTheme: base.primaryTextTheme.apply(fontFamily: 'Cairo'),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<Locale>(
      valueListenable: AppLocaleController.current,
      builder: (context, locale, _) {
        return ValueListenableBuilder<AppThemeChoice>(
          valueListenable: AppThemeController.current,
          builder: (context, choice, _) {
            return Localizations.override(
              context: context,
              locale: locale,
              delegates: appLocalizationDelegates,
              child: Directionality(
                textDirection: locale.languageCode == 'ar'
                    ? TextDirection.rtl
                    : TextDirection.ltr,
                child: Theme(
                  data: _themeFor(_isDark(context, choice)),
                  // material_ui has its own ScaffoldMessenger, the app only
                  // provides the one from flutter/material.
                  child: ScaffoldMessenger(
                    // Android back: pop the settings sub screen first, and
                    // only leave the tab when we are on the settings root.
                    child: NavigatorPopHandler(
                      onPop: () => _navigatorKey.currentState?.maybePop(),
                      // two navigators must not share the app hero controller
                      child: HeroControllerScope.none(
                        child: Navigator(
                          key: _navigatorKey,
                          onGenerateRoute: (_) => MaterialPageRoute<void>(
                            builder: (_) => widget.child,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}

/// Real sign out for the logout button inside settings.
/// Same two steps the provider home already uses: sign out, go to login.
Future<void> signOutAndGoToLogin(BuildContext context) async {
  // remove this phone from the account's push list + stop the realtime
  // listener, BEFORE the session disappears
  await PushService.instance.beforeSignOut();
  await Supabase.instance.client.auth.signOut();
  if (context.mounted) GoRouter.of(context).go('/loginUser');
}

/// Reads the signed in user's own row from `users` (RLS allows select-own).
/// Never throws: on any problem the profile screen just shows empty fields.
Future<Map<String, dynamic>?> fetchMyUserRow() async {
  try {
    final uid = Supabase.instance.client.auth.currentUser?.id;
    if (uid == null) return null;
    final row = await Supabase.instance.client
        .from('users')
        .select('full_name, phone, city, region')
        .eq('id', uid)
        .maybeSingle();
    return row == null ? null : Map<String, dynamic>.from(row);
  } catch (_) {
    return null;
  }
}
