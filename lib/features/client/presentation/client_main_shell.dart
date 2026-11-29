import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/features/client/client_setting/client_settings/client_profile/presentation/screens/client_settings_page.dart';
import 'package:sanad/features/client/divisions/presentation/screens/division.dart';
import 'package:sanad/features/client/client_home/presentation/screens/client_home_screen.dart';
import 'package:sanad/features/client/client_requests/presentation/manager/client_requests_provider.dart';
import 'package:sanad/features/client/client_requests/presentation/screens/client_requests_screen.dart';
import 'package:sanad/features/notifications/data/push_service.dart';
import 'package:sanad/features/notifications/presentation/manager/notifications_controller.dart';
import 'package:sanad/l10n/app_localizations.dart';

class ClientMainShell extends StatefulWidget {
  final int initialIndex;

  const ClientMainShell({super.key, this.initialIndex = 3});

  @override
  State<ClientMainShell> createState() => _ClientMainShellState();
}

class _ClientMainShellState extends State<ClientMainShell> {
  late int _currentIndex;

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
    NotificationsController.instance.start();
    PushService.instance.registerForCurrentUser();
    WidgetsBinding.instance.addPostFrameCallback(
      (_) => PushService.instance.openIfPending(),
    );
  }

  @override
  void didUpdateWidget(covariant ClientMainShell oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.initialIndex == widget.initialIndex) return;

    _currentIndex = widget.initialIndex;
    if (_currentIndex == 1) {
      _loadRequestsAfterFrame();
    }
  }

  void _loadRequestsAfterFrame() {
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) {
        context.read<ClientRequestsProvider>().loadRequests();
      }
    });
  }

  void _selectTab(int index) {
    setState(() => _currentIndex = index);
    if (index == 1) {
      context.read<ClientRequestsProvider>().loadRequests();
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    final pages = [
      // Account tab = the settings module
      const ClientSettingsPage(),
      ClientRequestsScreen(
        onBackToHome: () => _selectTab(3),
        onNewRequest: () => _selectTab(3),
      ),
      const CategoriesScreen(),
      ClientHomeScreen(onBrowseCategories: () => _selectTab(2)),
    ];
    return Directionality(
      textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
      child: Scaffold(
        backgroundColor: context.appPalette.cream,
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
                    label: l10n.myRequestsNavigation,
                  ),
                  _buildNavigationItem(
                    index: 2,
                    icon: Icons.grid_view_rounded,
                    label: l10n.categoriesNavigation,
                  ),
                  _buildNavigationItem(
                    index: 3,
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
        onTap: () => _selectTab(index),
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
