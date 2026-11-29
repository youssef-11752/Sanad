import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/shared_settings/core/models/profile_data.dart';
import 'package:sanad/features/shared_settings/core/state/customer_profile_store.dart';
import 'package:sanad/features/shared_settings/shared/profile/profile_settings_screen.dart';

/// Customer profile entry point. Initial values can come from the sign-in flow.
class UserProfileScreen extends StatefulWidget {
  static const routeName = '/client/profile';

  final String name;
  final String phone;
  final String location;
  final ValueChanged<int>? onNavigationTap;
  final bool showBottomNav;
  final Future<void> Function()? onLogout;

  const UserProfileScreen({
    super.key,
    this.name = 'مريم حسن',
    this.phone = '01135045965',
    this.location = 'القاهرة، مدينة نصر',
    this.onNavigationTap,
    this.showBottomNav = true,
    this.onLogout,
  });

  @override
  State<UserProfileScreen> createState() => _UserProfileScreenState();
}

class _UserProfileScreenState extends State<UserProfileScreen> {
  @override
  void initState() {
    super.initState();
    CustomerProfileStore.initializeIfNeeded(
      ProfileData.fromLocation(
        fullName: widget.name,
        phoneNumber: widget.phone,
        location: widget.location,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ProfileSettingsScreen(
      accountType: ProfileAccountType.customer,
      onNavigationTap: widget.onNavigationTap,
      showBottomNav: widget.showBottomNav,
      onLogout: widget.onLogout,
    );
  }
}
