import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:material_ui/material_ui.dart' as material_ui;
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/routes/app_router.dart';
import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:provider/provider.dart';
import 'package:sanad/features/client/client_home/presentation/manager/client_home_provider.dart';
import 'package:sanad/features/client/client_requests/presentation/manager/client_requests_provider.dart';
import 'package:sanad/features/session_security/data/session_security_controller.dart';
import 'package:sanad/features/session_security/presentation/session_security_host.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Supabase.initialize(
    url: 'https://kdzvfetkbgicvfgedpuc.supabase.co',
    publishableKey: 'sb_publishable_r3XiLkp2Ny-9pay-MbEtBg_1mY4Z1TT',
  );

  // Load the language chosen in Settings (Arabic is the default). If storage
  // is not available we simply keep Arabic.
  try {
    await AppPreferences.load();
  } catch (_) {}

  // Push notifications (Firebase). It never throws: if Firebase is not set up
  // yet the app works normally and only the phone notifications are off.
  await PushService.instance.init(
    onOpenNotifications: () {
      if (Supabase.instance.client.auth.currentUser != null) {
        router.push('/notifications');
      }
    },
  );
  await SessionSecurityController.instance.start();

  // السطر دا علشان البرنامج يكون بالطول بسس ومش ينفع يكون بالعرض
  SystemChrome.setPreferredOrientations([
    DeviceOrientation.portraitUp,
    DeviceOrientation.portraitDown,
  ]);

  // محدش ليه دعوة بال 3 سطور دول

  final supabase = Supabase.instance.client;
  debugPrint('Supabase initialized!');
  debugPrint('Supabase client: ${supabase.toString()}');

  runApp(const Sanad());
}

class Sanad extends StatelessWidget {
  const Sanad({super.key});

  //محدش يلعب في الحته دي يجدعاااااااااان
  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,

      child: MultiProvider(
        providers: [
          ChangeNotifierProvider(create: (context) => ClientHomeProvider()),
          ChangeNotifierProvider(create: (context) => ClientRequestsProvider()),
        ],
        // Settings locale and theme changes are applied at the app root.
        child: ValueListenableBuilder<Locale>(
          valueListenable: AppLocaleController.current,
          builder: (context, locale, _) =>
              ValueListenableBuilder<AppThemeChoice>(
                valueListenable: AppThemeController.current,
                builder: (context, themeChoice, _) {
                  final themeMode = switch (themeChoice) {
                    AppThemeChoice.light => ThemeMode.light,
                    AppThemeChoice.dark => ThemeMode.dark,
                    AppThemeChoice.system => ThemeMode.system,
                  };
                  final baseLightTheme = ThemeData(fontFamily: 'Cairo');
                  final lightTheme = baseLightTheme.copyWith(
                    textTheme: baseLightTheme.textTheme.apply(
                      bodyColor: AppPalette.light.darkTeal,
                      displayColor: AppPalette.light.darkTeal,
                    ),
                    extensions: const [AppPalette.light],
                  );
                  final baseDarkTheme = ThemeData.dark();
                  final darkTheme = baseDarkTheme.copyWith(
                    scaffoldBackgroundColor: const Color(0xFF14221F),
                    cardColor: const Color(0xFF20332F),
                    colorScheme: ColorScheme.dark(
                      primary: AppColors.lightTeal,
                      secondary: AppColors.coral,
                      surface: const Color(0xFF20332F),
                      onSurface: const Color(0xFFF4F0E7),
                    ),
                    textTheme: baseDarkTheme.textTheme.apply(
                      fontFamily: 'Cairo',
                      bodyColor: AppPalette.dark.darkTeal,
                      displayColor: AppPalette.dark.darkTeal,
                    ),
                    primaryTextTheme: baseDarkTheme.primaryTextTheme.apply(
                      fontFamily: 'Cairo',
                    ),
                    extensions: const [AppPalette.dark],
                  );

                  return MaterialApp.router(
                    theme: lightTheme,
                    darkTheme: darkTheme,
                    themeMode: themeMode,
                    title: 'Sanad',
                    locale: locale,
                    debugShowCheckedModeBanner: false,
                    scaffoldMessengerKey: rootMessengerKey,
                    builder: (context, child) => SessionSecurityHost(
                      child: child ?? const SizedBox.shrink(),
                    ),
                    localizationsDelegates: [
                      AppLocalizations.delegate,
                      GlobalMaterialLocalizations.delegate,
                      material_ui.GlobalMaterialLocalizations.delegate,
                      GlobalWidgetsLocalizations.delegate,
                      GlobalCupertinoLocalizations.delegate,
                    ],
                    supportedLocales: AppLocalizations.supportedLocales,
                    routerConfig: router,
                  );
                },
              ),
        ),
      ),
    );
  }
}
