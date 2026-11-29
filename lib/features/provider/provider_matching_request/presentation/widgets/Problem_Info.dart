import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/request_model.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/l10n/app_localizations.dart';

class ProblemInfo extends StatelessWidget {
  const ProblemInfo({super.key, required this.request});

  final RequestModel request;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    final customerFirstName = firstNameOrFallback(
      request.customerName,
      fallback: localizations!.customerFallback,
    );
    return Container(
      width: double.infinity,
      height: 234,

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

        children: [
          Container(
            alignment: AlignmentDirectional.centerStart,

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
                fontSize: 20,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          SizedBox(height: 15),

          Row(
            children: [
              Container(
                width: 83,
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
                    "✓  ${request.cityName ?? ''}",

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
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              localizations.problemDescriptionBy(customerFirstName),

              style: TextStyle(
                fontSize: 14,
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

          SizedBox(height: 15),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              request.description ?? '',

              style: TextStyle(
                fontSize: 14,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.darkTeal,
              ),
            ),
          ),

          SizedBox(height: 15),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              request.imageUrl == null
                  ? localizations.noImagesAttached
                  : localizations.imageAttached,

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
