import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/shared_settings/core/app_colors.dart';
import 'package:sanad/features/shared_settings/shared/l10n/app_localizations.dart';

class ProfileBottomNav extends StatelessWidget {
  final AppLocalizations l10n;
  final bool isProvider;
  final ValueChanged<int>? onTap;

  const ProfileBottomNav({
    super.key,
    required this.l10n,
    required this.isProvider,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    final inactiveColor = isDark ? Colors.white60 : AppColors.grey;
    final borderColor = isDark
        ? const Color(0xFF344540)
        : const Color(0xFFE5DDCA);

    final items = [
      _NavItem(Icons.home_outlined, l10n.home),
      _NavItem(
        Icons.grid_view_outlined,
        isProvider ? l10n.services : l10n.categories,
      ),
      _NavItem(
        Icons.assignment_outlined,
        isProvider ? l10n.orders : l10n.myRequests,
      ),
      _NavItem(Icons.person_outline, l10n.account),
    ];

    return Container(
      decoration: BoxDecoration(
        color: Theme.of(context).cardColor,
        border: Border(top: BorderSide(color: borderColor, width: 1)),
      ),
      padding: const EdgeInsets.only(top: 6, bottom: 5),
      child: Row(
        textDirection: Directionality.of(context),
        children: List.generate(items.length, (index) {
          final item = items[index];
          final selected = index == 3;
          return Expanded(
            child: InkWell(
              onTap: () => onTap?.call(index),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Icon(
                    item.icon,
                    size: 17,
                    color: selected ? AppColors.coral : inactiveColor,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    item.label,
                    style: TextStyle(
                      fontSize: 9,
                      color: selected ? AppColors.coral : inactiveColor,
                      fontWeight: selected
                          ? FontWeight.bold
                          : FontWeight.normal,
                    ),
                  ),
                  if (selected)
                    Container(
                      margin: const EdgeInsets.only(top: 2),
                      width: 13,
                      height: 2,
                      decoration: BoxDecoration(
                        color: AppColors.coral,
                        borderRadius: BorderRadius.circular(4),
                      ),
                    ),
                ],
              ),
            ),
          );
        }),
      ),
    );
  }
}

class _NavItem {
  final IconData icon;
  final String label;
  const _NavItem(this.icon, this.label);
}
