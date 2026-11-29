import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class OrdersInfo extends StatelessWidget {
  const OrdersInfo({
    super.key,
    required this.scheduled,
    required this.accepted,
    required this.completed,
  });

  final int scheduled;
  final int accepted;
  final int completed;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      spacing: 5,

      children: [
        Container(
          width: 75,
          height: 22,

          decoration: BoxDecoration(
            color: context.appPalette.ivory,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 5,
              ),
            ],
          ),

          child: Center(
            child: Text(
              localizations!.scheduledCount(scheduled),

              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
                color: context.appPalette.rust,
                fontSize: 11,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),

        Container(
          width: 75,
          height: 22,

          decoration: BoxDecoration(
            color: context.appPalette.stoneWhite,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 5,
              ),
            ],
          ),

          child: Center(
            child: Text(
              localizations.acceptedCount(accepted),

              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
                color: context.appPalette.darkTeal,
                fontSize: 11,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),

        Container(
          width: 90,
          height: 22,

          decoration: BoxDecoration(
            color: context.appPalette.stoneWhite,
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 5,
              ),
            ],
          ),

          child: Center(
            child: Text(
              localizations.completedCount(completed),

              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
                color: context.appPalette.darkTeal,
                fontSize: 11,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
              ),
            ),
          ),
        ),
      ],
    );
  }
}
