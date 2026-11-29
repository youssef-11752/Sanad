import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class AppBarActions extends StatelessWidget {
  const AppBarActions({super.key, required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Row(
      children: [
        Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,

          children: [
            Text(
              localizations!.providerAccount,
              style: TextStyle(
                fontSize: 12,
                fontWeight: FontWeight.w400,
                fontFamily: "Cairo",
                color: context.appPalette.dimGray,
              ),
            ),

            Text(
              localizations.goodMorning(name),
              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
                fontSize: 25,
                fontWeight: FontWeight.w700,
                fontFamily: "Cairo",
                color: context.appPalette.darkTeal,
              ),
            ),
          ],
        ),

        SizedBox(width: 11),
      ],
    );
  }
}
