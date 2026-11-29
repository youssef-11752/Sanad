import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:sanad/features/provider/provider_jobs/presentation/cubit/jobs_cubit.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/l10n/app_localizations.dart';

class NextJop extends StatelessWidget {
  const NextJop({super.key, required this.visit});

  final VisitModel visit;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 351,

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
          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              visit.title,

              style: TextStyle(
                fontSize: 20,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              "${visit.customerName} • ${visit.issueCode}",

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
              formatVisitTime(
                visit.scheduledAt,
                locale: localizations!.localeName,
                missingDate: localizations.visitNotScheduled,
              ),

              style: TextStyle(
                fontSize: 14,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              visit.address ?? '',

              style: TextStyle(
                fontSize: 13,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            spacing: 5,

            children: [
              Container(
                width: 67,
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
                    "✓ ${localizations.acceptedStatus}",

                    style: TextStyle(
                      color: context.appPalette.darkTeal,
                      fontSize: 11,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              Container(
                width: 67,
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
                    "← ${localizations.scheduledStatus}",

                    style: TextStyle(
                      color: context.appPalette.darkTeal,
                      fontSize: 11,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),

              Container(
                width: 85,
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
                    localizations.completionLater,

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
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),

              boxShadow: [
                BoxShadow(
                  color: context.appPalette.boxshadowcolor,
                  offset: Offset(5, 5),
                  blurRadius: 5,
                ),
              ],
            ),

            child: ElevatedButton(
              onPressed: () => Navigator.pushNamed(
                context,
                '/MatchingRequest',
                arguments: visit.issueId ?? visit.id,
              ),

              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  context.appPalette.rust,
                ),

                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 53)),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              child: Text(
                localizations.visitDetailsAndContact,

                style: TextStyle(
                  color: context.appPalette.stoneWhite,
                  fontSize: 15,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),

              boxShadow: [
                BoxShadow(
                  color: context.appPalette.boxshadowcolor,
                  offset: Offset(5, 5),
                  blurRadius: 5,
                ),
              ],
            ),

            child: ElevatedButton(
              onPressed: () =>
                  context.read<JobsCubit>().startInspection(visit.id),

              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(
                  context.appPalette.stoneWhite,
                ),

                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 53)),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              child: Text(
                localizations.startInspectionOnArrival,

                style: TextStyle(
                  shadows: [
                    Shadow(
                      color: context.appPalette.boxshadowcolor,
                      offset: Offset(5, 5),
                      blurRadius: 9,
                    ),
                  ],
                  color: context.appPalette.darkTeal,
                  fontSize: 15,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
