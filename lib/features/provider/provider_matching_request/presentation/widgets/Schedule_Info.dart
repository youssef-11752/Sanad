import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:sanad/core/utils/formatters.dart';

class ScheduleInfo extends StatelessWidget {
  const ScheduleInfo({super.key, required this.request});

  final RequestModel request;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 161,

      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: const Color.fromARGB(255, 245, 243, 234),
        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 3, color: context.appPalette.cream),
        boxShadow: [
          BoxShadow(color: context.appPalette.boxshadowcolor, offset: Offset(5, 5), blurRadius: 3),
        ],
      ),

      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.start,
        spacing: 13,

        children: [
          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              localizations!.visitAndArea,

              style: TextStyle(
                fontSize: 15,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              formatVisitTime(
                request.assignedDate,
                locale: localizations.localeName,
                missingDate: localizations.visitNotScheduled,
                includeYear: true,
              ),

              style: TextStyle(
                fontSize: 13,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              request.cityName ?? '',

              style: TextStyle(
                fontSize: 13,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              localizations.addressAfterAcceptance,

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.dimGray,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
