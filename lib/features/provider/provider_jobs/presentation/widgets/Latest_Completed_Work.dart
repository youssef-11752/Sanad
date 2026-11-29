import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class LatestCompletedWork extends StatelessWidget {
  const LatestCompletedWork({super.key, required this.visit});

  final VisitModel visit;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 171,

      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: context.appPalette.seaShell,
        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 3, color: context.appPalette.cream),
        boxShadow: [
          BoxShadow(
            color: context.appPalette.boxshadowcolor,
            offset: Offset(5, 5),
            blurRadius: 3,
          ),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        spacing: 15,

        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            spacing: 5,

            children: [
              Text(
                visit.code,

                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 11,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),

              Container(
                width: 120,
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
                    localizations!.completedAndCollected,

                    style: TextStyle(
                      color: context.appPalette.darkTeal,
                      fontSize: 11,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              "• ${visit.title}",

              style: TextStyle(
                fontSize: 17,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              "${visit.customerName} • ${visit.completedAt == null ? '' : formatDate(visit.completedAt!, locale: localizations.localeName)}",

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.dimGray,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              localizations.totalAmount(
                formatMoney(
                  visit.price?.toString(),
                  locale: localizations.localeName,
                ),
              ),

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w600,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
