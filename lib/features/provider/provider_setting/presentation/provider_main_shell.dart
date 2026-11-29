import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/provider/provider_botton_navigation_bar/presentation/widgets/Navigation_Controller.dart';
import 'package:sanad/features/provider/provider_home/presentation/screens/provider_home_page.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/screens/provider_jobs.dart';
import 'package:sanad/features/provider/provider_setting/provider_settings/provider_profile/presentation/screens/provider_settings_page.dart';
import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/l10n/app_localizations.dart';

/// Main provider screen with account, orders and home tabs.
class ProviderMainShell extends StatefulWidget {
  final int initialIndex;

  const ProviderMainShell({super.key, this.initialIndex = 2});

  @override
  State<ProviderMainShell> createState() => _ProviderMainShellState();
}

class _ProviderMainShellState extends State<ProviderMainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    // "View all" on the provider home asks for the jobs tab (index 1)
    bottomNavIndex.addListener(_onProviderTabRequest);
    NotificationsController.instance.start();
    PushService.instance.registerForCurrentUser();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => PushService.instance.openIfPending(),
    );
  }

  void _onProviderTabRequest() {
    if (bottomNavIndex.value != 1) return;
    bottomNavIndex.value = 0; // reset so the next tap notifies again
    if (mounted) setState(() => _currentIndex = 1);
  }

  @override
  void dispose() {
    bottomNavIndex.removeListener(_onProviderTabRequest);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final pages = [
      const ProviderSettingsPage(),
      ProviderJobs(onBack: () => setState(() => _currentIndex = 2)),
      const ProviderHomePage(),
    ];
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: context.appPalette.cream,
        // IndexedStack keeps each tab alive, so settings are not reloaded
        body: IndexedStack(index: _currentIndex, children: pages),
        bottomNavigationBar: Container(
          decoration: BoxDecoration(
            color: context.appPalette.seaShell,
            boxShadow: [
              BoxShadow(
                color: Color(0x1A000000),
                blurRadius: 12,
                offset: Offset(0, -2),
              ),
            ],
          ),
          child: SafeArea(
            top: false,
            child: SizedBox(
              height: 72,
              child: Row(
                children: [
                  _buildNavigationItem(
                    index: 0,
                    icon: Icons.person_outline,
                    label: l10n.accountNavigation,
                    badge: NotificationsController.instance.unreadCount,
                  ),
                  _buildNavigationItem(
                    index: 1,
                    icon: Icons.assignment_outlined,
                    label: l10n.providerOrdersNavigation,
                  ),
                  _buildNavigationItem(
                    index: 2,
                    icon: Icons.home_outlined,
                    label: l10n.homeNavigation,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildNavigationItem({
    required int index,
    required IconData icon,
    required String label,
    ValueListenable<int>? badge,
  }) {
    final selected = _currentIndex == index;
    final color = selected
        ? context.appPalette.rust
        : context.appPalette.darkTeal;
    final iconWidget = Icon(icon, color: color, size: 23);

    return Expanded(
      child: InkWell(
        onTap: () => setState(() => _currentIndex = index),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            badge == null
                ? iconWidget
                : ValueListenableBuilder<int>(
                    valueListenable: badge,
                    builder: (context, count, _) => Badge(
                      isLabelVisible: count > 0,
                      label: Text(count > 99 ? '99+' : '$count'),
                      backgroundColor: context.appPalette.rust,
                      textColor: Colors.white,
                      child: iconWidget,
                    ),
                  ),
            const SizedBox(height: 5),
            Text(
              label,
              style: TextStyle(
                color: color,
                fontSize: 11,
                fontWeight: selected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
