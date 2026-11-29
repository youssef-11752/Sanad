import 'package:material_ui/material_ui.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:sanad/features/provider/provider_botton_navigation_bar/presentation/widgets/Navigation_Controller.dart';
import 'package:sanad/features/provider/provider_home/presentation/screens/provider_home_page.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/screens/provider_jobs.dart';

class BottomNavigationBarWidget extends StatelessWidget {
  const BottomNavigationBarWidget({super.key});

  static const List<String> _icons = [
    'assets/icons/house.svg',
    'assets/icons/clipboard-list.svg',
    'assets/icons/user-round.svg',
  ];

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<int>(
      valueListenable: bottomNavIndex,
      builder: (context, currentIndex, _) {
        final localizations = AppLocalizations.of(context)!;
        final labels = [
          localizations.homeTab,
          localizations.jobsTab,
          localizations.accountTab,
        ];
        final pages = [
          const ProviderHomePage(),
          ProviderJobs(onBack: () => bottomNavIndex.value = 0),
          Center(child: Text(localizations.accountTab)),
        ];

        return Scaffold(
          body: IndexedStack(index: currentIndex, children: pages),

          bottomNavigationBar: SafeArea(
            child: Container(
              height: 78,

              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),

              decoration: BoxDecoration(
                color: context.appPalette.seaShell,
                boxShadow: [
                  BoxShadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: const Offset(0, -2),
                    blurRadius: 6,
                  ),
                ],
              ),

              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,

                children: List.generate(pages.length, (index) {
                  return _BottomNavItem(
                    iconPath: _icons[index],
                    label: labels[index],
                    isSelected: currentIndex == index,
                    onTap: () => bottomNavIndex.value = index,
                  );
                }),
              ),
            ),
          ),
        );
      },
    );
  }
}

class _BottomNavItem extends StatelessWidget {
  final String iconPath;
  final String label;
  final bool isSelected;
  final VoidCallback onTap;

  const _BottomNavItem({
    required this.iconPath,
    required this.label,
    required this.isSelected,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final Color labelColor = isSelected ? context.appPalette.cream : context.appPalette.darkTeal;
    final Color iconColor = isSelected ? context.appPalette.cream : context.appPalette.darkTeal;
    final Color backgroundColor = isSelected ? context.appPalette.darkTeal : Colors.transparent;

    return Expanded(
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onTap,

        child: Center(
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 300),
            curve: Curves.easeInOut,
            width: isSelected ? 78 : 60,
            height: 60,
            padding: const EdgeInsets.symmetric(horizontal: 8),

            decoration: BoxDecoration(
              color: backgroundColor,
              borderRadius: BorderRadius.circular(18),
            ),

            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,

              children: [
                SvgPicture.asset(
                  iconPath,
                  width: 23,
                  height: 23,
                  colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
                ),

                const SizedBox(height: 2),

                Text(
                  label,

                  softWrap: false,
                  maxLines: 1,

                  style: TextStyle(
                    shadows: [
                      Shadow(
                        color: context.appPalette.boxshadowcolor,
                        offset: const Offset(5, 5),
                        blurRadius: 5,
                      ),
                    ],
                    color: labelColor,
                    fontSize: 11,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
