import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/notifications/notification_texts.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/features/notifications/presentation/screens/notifications_screen.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/core/app_preferences.dart';
import 'package:sanad/features/shared_settings/core/models/profile_data.dart';
import 'package:sanad/features/shared_settings/core/state/customer_profile_store.dart';
import 'package:sanad/features/shared_settings/shared/l10n/app_localizations.dart';
import 'package:sanad/features/shared_settings/shared/settings/appearance_screen.dart';
import 'package:sanad/features/shared_settings/shared/settings/help_support_screen.dart';
import 'package:sanad/features/shared_settings/shared/settings/language_screen.dart';
import 'package:sanad/features/shared_settings/shared/profile/personal_profile_screen.dart';
import 'package:sanad/features/shared_settings/shared/settings/privacy_policy_screen.dart';
import 'package:sanad/features/shared_settings/shared/widgets/profile_bottom_nav.dart';
import 'package:sanad/features/shared_settings/shared/widgets/profile_header_card.dart';
import 'package:sanad/features/shared_settings/shared/widgets/settings_tile.dart';

enum ProfileAccountType { customer, provider }

class ProfileSettingsScreen extends StatefulWidget {
  final ProfileAccountType accountType;
  final String name;
  final String phone;
  final String location;
  final ValueChanged<int>? onNavigationTap;

  // Added for the app integration: the main shell already has its own bottom
  // bar, so it passes false here. Default true keeps the old behaviour.
  final bool showBottomNav;

  // Added for the app integration: real sign-out. When null the screen keeps
  // the old "not connected" message.
  final Future<void> Function()? onLogout;

  const ProfileSettingsScreen({
    super.key,
    required this.accountType,
    this.name = 'مريم حسن',
    this.phone = '01135045965',
    this.location = 'القاهرة، مدينة نصر',
    this.onNavigationTap,
    this.showBottomNav = true,
    this.onLogout,
  });

  @override
  State<ProfileSettingsScreen> createState() => _ProfileSettingsScreenState();
}

class _ProfileSettingsScreenState extends State<ProfileSettingsScreen> {
  bool get isProvider => widget.accountType == ProfileAccountType.provider;

  @override
  Widget build(BuildContext context) {
    if (isProvider) {
      return _buildSettings(
        context,
        ProfileData.fromLocation(
          fullName: widget.name,
          phoneNumber: widget.phone,
          location: widget.location,
        ),
      );
    }
    return ValueListenableBuilder<ProfileData>(
      valueListenable: CustomerProfileStore.current,
      builder: (context, customerProfile, child) =>
          _buildSettings(context, customerProfile),
    );
  }

  Widget _buildSettings(BuildContext context, ProfileData profile) {
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      backgroundColor: Theme.of(context).scaffoldBackgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.fromLTRB(19, 12, 19, 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    _buildPageTitle(context, l10n),
                    const SizedBox(height: 18),
                    ProfileHeaderCard(
                      name: profile.fullName,
                      phone: profile.phoneNumber,
                      location: profile.location,
                      accountLabel: isProvider
                          ? l10n.accountProvider
                          : l10n.accountCustomer,
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(context, l10n.yourAccount),
                    const SizedBox(height: 11),
                    SettingsTile(
                      icon: Icons.person_outline,
                      title: l10n.personalProfile,
                      subtitle: l10n.personalProfileSubtitle,
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => PersonalProfileScreen(
                            profile: profile,
                            canEdit: !isProvider,
                            onSave: isProvider
                                ? null
                                : CustomerProfileStore.save,
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    // opens the notifications screen (same for client and
                    // provider); the subtitle shows the unread count
                    ValueListenableBuilder<int>(
                      valueListenable: NotificationsController.instance.unreadCount,
                      builder: (context, unread, _) => SettingsTile(
                        icon: unread > 0
                            ? Icons.notifications_active_outlined
                            : Icons.notifications_none,
                        title: l10n.notifications,
                        subtitle: NotificationTexts.of(context).tileSubtitle(unread),
                        onTap: () => Navigator.of(context).push<void>(
                          MaterialPageRoute<void>(
                            builder: (_) => const NotificationsScreen(),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 18),
                    _sectionTitle(context, l10n.appPreferences),
                    const SizedBox(height: 11),
                    SettingsTile(
                      icon: Icons.wb_sunny_outlined,
                      title: l10n.appearance,
                      subtitle: _appearanceSubtitle(l10n),
                      onTap: _openAppearanceScreen,
                    ),
                    const SizedBox(height: 10),
                    SettingsTile(
                      icon: Icons.translate,
                      title: l10n.language,
                      subtitle: l10n.languageSubtitle,
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => const LanguageScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SettingsTile(
                      icon: Icons.shield_outlined,
                      title: l10n.privacyAndServicePolicy,
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => const PrivacyPolicyScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 10),
                    SettingsTile(
                      icon: Icons.help_outline,
                      title: l10n.helpAndSupport,
                      subtitle: l10n.helpAndSupportSubtitle,
                      onTap: () => Navigator.of(context).push<void>(
                        MaterialPageRoute<void>(
                          builder: (_) => const HelpSupportScreen(),
                        ),
                      ),
                    ),
                    const SizedBox(height: 14),
                    SizedBox(
                      height: 38,
                      child: OutlinedButton(
                        onPressed: () => _confirmLogout(l10n),
                        style: OutlinedButton.styleFrom(
                          backgroundColor: AppColors.teal,
                          foregroundColor: Colors.white,
                          side: const BorderSide(color: AppColors.coral),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Text(
                          l10n.logout,
                          style: const TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            if (widget.showBottomNav)
              ProfileBottomNav(
                l10n: l10n,
                isProvider: isProvider,
                onTap: widget.onNavigationTap,
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildPageTitle(BuildContext context, AppLocalizations l10n) {
    final isRtl = Directionality.of(context) == TextDirection.rtl;
    return Row(
      textDirection: TextDirection.ltr,
      mainAxisAlignment: isRtl
          ? MainAxisAlignment.end
          : MainAxisAlignment.start,
      children: isRtl
          ? [
              Flexible(
                child: Text(
                  l10n.profileSettingsTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(width: 7),
              Icon(
                Icons.arrow_forward,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
            ]
          : [
              Icon(
                Icons.arrow_back,
                size: 16,
                color: Theme.of(context).colorScheme.primary,
              ),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  l10n.profileSettingsTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.primary,
                    fontSize: 17,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ],
    );
  }

  Widget _sectionTitle(BuildContext context, String title) {
    return Align(
      alignment: AlignmentDirectional.centerStart,
      child: Text(
        title,
        style: TextStyle(
          color: Theme.of(context).colorScheme.primary,
          fontSize: 14,
          fontWeight: FontWeight.bold,
        ),
      ),
    );
  }

  String _appearanceSubtitle(AppLocalizations l10n) {
    switch (AppThemeController.current.value) {
      case AppThemeChoice.dark:
        return l10n.themeDark;
      case AppThemeChoice.light:
        return l10n.themeLight;
      case AppThemeChoice.system:
        return l10n.themeSystem;
    }
  }

  Future<void> _openAppearanceScreen() async {
    await Navigator.push<void>(
      context,
      MaterialPageRoute<void>(builder: (_) => const AppearanceScreen()),
    );
    if (!mounted) return;
    setState(() {});
  }

  void _confirmLogout(AppLocalizations l10n) {
    showDialog<void>(
      context: context,
      builder: (dialogContext) => AlertDialog(
        title: Text(l10n.logout),
        content: Text(l10n.logoutPrompt),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: Text(l10n.cancel),
          ),
          TextButton(
            onPressed: () {
              Navigator.pop(dialogContext);
              final logout = widget.onLogout;
              if (logout != null) {
                logout();
                return;
              }
              ScaffoldMessenger.of(
                context,
              ).showSnackBar(SnackBar(content: Text(l10n.logoutNotConnected)));
            },
            child: Text(l10n.logout),
          ),
        ],
      ),
    );
  }
}
