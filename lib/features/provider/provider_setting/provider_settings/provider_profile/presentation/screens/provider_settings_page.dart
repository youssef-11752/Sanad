import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/provider_setting/provider_settings/provider_profile/presentation/screens/provider_profile_screen.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/glue/settings_scope.dart';

/// The "Account" tab of the provider (technician) bottom navigation.
/// Only plugs the settings module into the app; the screens are unchanged.
class ProviderSettingsPage extends StatelessWidget {
  const ProviderSettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return const SettingsScope(child: _ProviderProfileLoader());
  }
}

// Loads the provider's own name / phone / city before showing the screen.
class _ProviderProfileLoader extends StatefulWidget {
  const _ProviderProfileLoader();

  @override
  State<_ProviderProfileLoader> createState() => _ProviderProfileLoaderState();
}

class _ProviderProfileLoaderState extends State<_ProviderProfileLoader> {
  Map<String, dynamic>? _row;
  bool _loaded = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final row = await fetchMyUserRow();
    if (mounted) {
      setState(() {
        _row = row;
        _loaded = true;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    if (!_loaded) {
      return const Scaffold(
        body: Center(child: CircularProgressIndicator(color: AppColors.teal)),
      );
    }
    final city = _row?['city']?.toString() ?? '';
    final region = _row?['region']?.toString() ?? '';
    return ProviderProfileScreen(
      name: _row?['full_name']?.toString() ?? '',
      phone: _row?['phone']?.toString() ?? '',
      // the screen splits this string back into city and district
      location: [city, region].where((p) => p.trim().isNotEmpty).join('، '),
      showBottomNav: false,
      onLogout: () => signOutAndGoToLogin(context),
    );
  }
}
