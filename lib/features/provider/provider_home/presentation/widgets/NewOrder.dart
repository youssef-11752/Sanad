import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/l10n/app_localizations.dart';

class Neworder extends StatelessWidget {
  const Neworder({super.key, required this.request});

  final RequestModel request;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 280,

      padding: EdgeInsets.all(17),

      decoration: BoxDecoration(
        color: context.appPalette.beige,

        borderRadius: BorderRadius.circular(25),
        border: Border.all(width: 2, color: context.appPalette.cream),
        boxShadow: [
          BoxShadow(color: context.appPalette.boxshadowcolor, offset: Offset(5, 5), blurRadius: 3),
        ],
      ),

      child: Column(
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              Text(
                request.code,

                style: TextStyle(
                  color: context.appPalette.dimGray,
                  fontSize: 11,
                  fontFamily: "Cairo",
                  fontWeight: FontWeight.w600,
                ),
              ),

              Container(
                width: 105,
                height: 24,

                decoration: BoxDecoration(
                  color: context.appPalette.ivory,
                  border: Border.all(width: 2, color: context.appPalette.cream),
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
                    localizations!.newPending,

                    style: TextStyle(
                      shadows: [
                        Shadow(
                          color: context.appPalette.boxshadowcolor,
                          offset: Offset(5, 5),
                          blurRadius: 7,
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
            ],
          ),

          SizedBox(height: 15),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              request.title,

              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(5, 5),
                    blurRadius: 9,
                  ),
                ],
                fontSize: 18,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          SizedBox(height: 15),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              request.customerAndCity,

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.dimGray,
              ),
            ),
          ),

          SizedBox(height: 15),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              formatVisitTime(
                request.assignedDate,
                locale: localizations.localeName,
                missingDate: localizations.visitNotScheduled,
              ),

              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.dimGray,
              ),
            ),
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Container(
                width: 93,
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
                    "✓  ${localizations.withinYourArea}",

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

              SizedBox(width: 15),

              Container(
                width: 72,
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
                    "✓  ${request.categoryName ?? ''} ",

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
          ),

          SizedBox(height: 15),

          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(width: 3, color: context.appPalette.cream),
              boxShadow: [
                BoxShadow(
                  color: context.appPalette.boxshadowcolor,
                  offset: Offset(5, 5),
                  blurRadius: 5,
                ),
              ],
            ),

            child: ElevatedButton(
              onPressed: () {
                Navigator.pushNamed(
                  context,
                  '/MatchingRequest',
                  arguments: request.id,
                );
              },

              style: ButtonStyle(
                backgroundColor: WidgetStatePropertyAll(context.appPalette.stoneWhite),

                minimumSize: WidgetStatePropertyAll(Size(double.infinity, 53)),
                shape: WidgetStatePropertyAll(
                  RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(15),
                  ),
                ),
              ),

              child: Text(
                localizations.viewRequestAndRespond,

                style: TextStyle(
                  shadows: [
                    Shadow(
                      color: context.appPalette.boxshadowcolor,
                      offset: Offset(5, 5),
                      blurRadius: 9,
                    ),
                  ],
                  color: context.appPalette.dimGray,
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
