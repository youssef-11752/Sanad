import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class Dashboard extends StatelessWidget {
  const Dashboard({
    super.key,
    required this.rating,
    required this.weeklyVisits,
    required this.matchingCount,
  });

  final double rating;
  final int weeklyVisits;
  final int matchingCount;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,

      children: [
        Container(
          width: 110,
          height: 100,

          decoration: BoxDecoration(
            color: context.appPalette.stoneWhite,
            border: Border.all(width: 2, color: context.appPalette.cream),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 4,
              ),
            ],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              Text(
                formatDigits(
                  rating.toStringAsFixed(1),
                  locale: localizations!.localeName,
                ),
                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 24,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                localizations.rating,
                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 13,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),

        Container(
          width: 110,
          height: 100,

          decoration: BoxDecoration(
            color: context.appPalette.stoneWhite,
            border: Border.all(width: 2, color: context.appPalette.cream),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 4,
              ),
            ],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              Text(
                formatDigits(weeklyVisits, locale: localizations.localeName),
                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 24,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                localizations.weeklyVisits,
                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 13,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),

        Container(
          width: 110,
          height: 100,

          decoration: BoxDecoration(
            color: context.appPalette.stoneWhite,
            border: Border.all(width: 2, color: context.appPalette.cream),
            borderRadius: BorderRadius.circular(10),
            boxShadow: [
              BoxShadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 4,
              ),
            ],
          ),

          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            spacing: 5,
            children: [
              Text(
                formatDigits(matchingCount, locale: localizations.localeName),

                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 24,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),

              Text(
                localizations.matchedRequests,
                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 13,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w400,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
