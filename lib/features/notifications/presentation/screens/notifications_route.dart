import 'package:flutter/widgets.dart';

import 'package:sanad/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:sanad/features/shared_settings/glue/settings_scope.dart';

/// Used by the `/notifications` go_router route: opens the same screen with
/// the settings theme and language, for example when the user taps a phone
/// notification or the in-app banner.
class NotificationsRoute extends StatelessWidget {
  const NotificationsRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsScope(child: NotificationsScreen());
  }
}
