import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/shared_settings/shared/profile/profile_settings_screen.dart';

class ProviderProfileScreen extends StatelessWidget {
  static const routeName = '/provider/profile';

  final String name;
  final String phone;
  final String location;
  final ValueChanged<int>? onNavigationTap;
  final bool showBottomNav;
  final Future<void> Function()? onLogout;

  const ProviderProfileScreen({
    super.key,
    this.name = 'مريم حسن',
    this.phone = '01135045965',
    this.location = 'القاهرة، مدينة نصر',
    this.onNavigationTap,
    this.showBottomNav = true,
    this.onLogout,
  });

  @override
  Widget build(BuildContext context) {
    return ProfileSettingsScreen(
      accountType: ProfileAccountType.provider,
      name: name,
      phone: phone,
      location: location,
      onNavigationTap: onNavigationTap,
      showBottomNav: showBottomNav,
      onLogout: onLogout,
    );
  }
}
