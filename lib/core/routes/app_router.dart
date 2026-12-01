import 'package:go_router/go_router.dart';
import 'package:provider/provider.dart';
import 'package:sanad/features/client/create_issue/data/models/create_issue_models.dart';
import 'package:sanad/features/client/create_issue/presentation/manager/create_issue_provider.dart';
import 'package:sanad/features/client/create_issue/presentation/screens/describe_issue_screen.dart';
import 'package:sanad/features/auth/presentation/screens/finish_otp_screen.dart';
import 'package:sanad/features/auth/presentation/screens/forget_password.dart';
import 'package:sanad/features/provider/provider_setting/presentation/provider_flow_host.dart';
import 'package:sanad/core/routes/root_navigator_key.dart';
import 'package:sanad/features/auth/presentation/screens/login_User_screen.dart';
import 'package:sanad/features/auth/presentation/screens/new_Password.dart';
import 'package:sanad/features/auth/presentation/screens/otp_screen.dart';
import 'package:sanad/features/auth/presentation/screens/signUp_Screen.dart';
import 'package:sanad/features/client/presentation/client_main_shell.dart';
import 'package:sanad/features/notifications/presentation/screens/notifications_route.dart';
import 'package:sanad/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:sanad/features/session_security/data/session_security_controller.dart';
import 'package:sanad/features/session_security/presentation/session_approval_screen.dart';
import 'package:sanad/features/splash/presentation/screens/splash_Screen.dart';
import 'package:sanad/features/sanad_assistant/presentation/manager/sanad_assistant_provider.dart';
import 'package:sanad/features/sanad_assistant/presentation/screens/sanad_assistant_screen.dart';

final GoRouter router = GoRouter(
  navigatorKey: rootNavigatorKey,
  initialLocation: '/splash',
  refreshListenable: SessionSecurityController.instance,
  redirect: (context, state) {
    final security = SessionSecurityController.instance;
    final isApprovalRoute = state.matchedLocation == '/sessionApproval';
    const authenticatedRoutes = {
      '/homeProvider',
      '/clientHome',
      '/notifications',
      '/createIssue',
      '/sanadAssistant',
    };

    if (security.mustBlockCurrentSession) {
      if (isApprovalRoute || state.matchedLocation == '/loginUser') {
        return null;
      }
      return Uri(
        path: '/sessionApproval',
        queryParameters: {'continue': state.uri.toString()},
      ).toString();
    }

    if (!security.hasAuthenticatedSession &&
        authenticatedRoutes.contains(state.matchedLocation)) {
      return '/loginUser';
    }

    if (isApprovalRoute) {
      if (!security.hasAuthenticatedSession) return '/loginUser';
      final destination = state.uri.queryParameters['continue'];
      if (destination == null ||
          !destination.startsWith('/') ||
          destination.startsWith('//')) {
        return '/splash';
      }
      return destination;
    }
    return null;
  },
  routes: [
    GoRoute(
      path: '/sessionApproval',
      builder: (context, state) => const SessionApprovalScreen(),
    ),
    GoRoute(
      path: '/homeProvider',
      builder: (context, state) => const ProviderFlowHost(),
    ),

    // opened when a phone notification / the in-app banner is tapped
    GoRoute(
      path: '/notifications',
      builder: (context, state) => const NotificationsRoute(),
    ),

    GoRoute(path: '/splash', builder: (context, state) => SplashScreen()),
    GoRoute(path: '/signUp', builder: (context, state) => SignupScreen()),
    GoRoute(
      path: '/otpScreen',
      builder: (context, state) =>
          OtpScreen(email: (state.extra as String?) ?? ''),
    ),
    GoRoute(path: '/newPassword', builder: (context, state) => NewPassword()),
    GoRoute(path: '/loginUser', builder: (context, state) => LoginUserScreen()),
    GoRoute(
      path: '/forgetPassword',
      builder: (context, state) => ForgetPassword(),
    ),
    GoRoute(path: '/finishOtp', builder: (context, state) => FinishOtpScreen()),
    GoRoute(
      path: '/onboarding',
      builder: (context, state) => OnboardingScreen(),
    ),
    GoRoute(
      path: '/clientHome',
      builder: (context, state) => ClientMainShell(
        initialIndex: state.uri.queryParameters['tab'] == 'requests' ? 1 : 3,
      ),
    ),
    GoRoute(
      path: '/createIssue',
      builder: (context, state) => ChangeNotifierProvider(
        create: (_) => CreateIssueProvider(state.extra as CreateIssueArgs),
        child: const DescribeIssueScreen(),
      ),
    ),
    GoRoute(
      path: '/sanadAssistant',
      builder: (context, state) {
        final roleExtra = state.extra as String?;
        final role = roleExtra == 'provider'
            ? AssistantRole.provider
            : AssistantRole.customer;
        return SanadAssistantScreen(role: role);
      },
    ),
  ],
);
