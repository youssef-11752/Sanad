import 'package:material_ui/material_ui.dart';

import 'user_profile_screen.dart';

import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/core/models/profile_data.dart';
import 'package:sanad/features/shared_settings/core/state/customer_profile_store.dart';
import 'package:sanad/features/shared_settings/glue/settings_scope.dart';

/// The "Account" tab of the client bottom navigation.
/// Only plugs the settings module into the app; the screens are unchanged.
class ClientSettingsPage extends StatelessWidget {
  const ClientSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsScope(child: _ClientProfileLoader());
  }
}

// Loads the real name / phone / city before the profile screen is shown.
class _ClientProfileLoader extends StatefulWidget {
  const _ClientProfileLoader();

  @override
  State<_ClientProfileLoader> createState() => _ClientProfileLoaderState();
}

class _ClientProfileLoaderState extends State<_ClientProfileLoader> {
  ProfileData? _profile;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final row = await fetchMyUserRow();
    final profile = ProfileData(
      fullName: row?['full_name']?.toString() ?? '',
      phoneNumber: row?['phone']?.toString() ?? '',
      city: row?['city']?.toString() ?? '',
      district: row?['region']?.toString() ?? '',
    );
    // save() (not initializeIfNeeded) so a second account that logs in on the
    // same device never sees the previous account's data.
    CustomerProfileStore.save(profile);
    if (mounted) setState(() => _profile = profile);
  }

  @override
  Widget build(BuildContext context) {
    final profile = _profile;
    if (profile == null) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppColors.teal)),
      );
    }
    return UserProfileScreen(
      name: profile.fullName,
      phone: profile.phoneNumber,
      location: profile.location,
      // the app shell already draws the bottom bar
      showBottomNav: false,
      onLogout: () => signOutAndGoToLogin(context),
    );
  }
}
