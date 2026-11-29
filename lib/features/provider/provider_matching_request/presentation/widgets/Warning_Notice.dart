import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sanad/l10n/app_localizations.dart';

class WarningNotice extends StatelessWidget {
  const WarningNotice({super.key, required this.assignedDate});

  final DateTime? assignedDate;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final when = assignedDate == null
        ? localizations!.aVisit
        : '${formatDay(assignedDate!, locale: localizations!.localeName)} ${formatTimeWindowSpoken(assignedDate!, locale: localizations.localeName)}';
    return Container(
      width: double.infinity,
      height: 73,

      padding: EdgeInsetsDirectional.only(end: 20, top: 10),

      decoration: BoxDecoration(
        color: context.appPalette.stoneWhite,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(width: 1.3, color: context.appPalette.cream),
        boxShadow: [
          BoxShadow(color: context.appPalette.boxshadowcolor, offset: Offset(5, 5), blurRadius: 9),
        ],
      ),

      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        spacing: 10,

        children: [
          SvgPicture.asset('assets/icons/shield-check.svg', color: context.appPalette.darkTeal),

          SizedBox(
            width: 250,

            child: Text(
              localizations.acceptanceWarning(when),

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
