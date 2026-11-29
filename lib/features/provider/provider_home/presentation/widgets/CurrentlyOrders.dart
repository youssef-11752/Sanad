import 'package:flutter/widgets.dart';
import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/visit_model.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/l10n/app_localizations.dart';
import 'package:sanad/features/provider/provider_botton_navigation_bar/presentation/widgets/Navigation_Controller.dart';

class Currentlyorders extends StatelessWidget {
  const Currentlyorders({super.key, required this.order});

  final VisitModel order;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Column(
      children: [
        Container(
          width: double.infinity,
          height: 255,

          padding: EdgeInsets.all(20),

          decoration: BoxDecoration(
            color: context.appPalette.federalBlue,
            borderRadius: BorderRadius.circular(25),
            border: Border.all(width: 2, color: context.appPalette.navajoWhite),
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
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.spaceBetween,

                children: [
                  Text(
                    order.code,

                    style: TextStyle(
                      color: context.appPalette.ivory,
                      fontSize: 11,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w600,
                    ),
                  ),

                  Container(
                    width: 80,
                    height: 24,

                    decoration: BoxDecoration(
                      color: context.appPalette.ivory,
                      border: Border.all(width: 2, color: context.appPalette.beige),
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
                        "• ${order.categoryName ?? ''}",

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
                  order.title,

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
                    color: context.appPalette.navajoWhite,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Container(
                alignment: AlignmentDirectional.centerEnd,

                child: Text(
                  "${order.customerName} • ${order.cityName ?? ''} • ${order.issueCode}",

                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w400,
                    color: context.appPalette.ivory,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Container(
                alignment: AlignmentDirectional.centerEnd,

                child: Text(
                  formatVisitTime(
                    order.scheduledAt,
                    locale: localizations!.localeName,
                    missingDate: localizations.visitNotScheduled,
                  ),

                  style: TextStyle(
                    fontSize: 12,
                    fontFamily: "Cairo",
                    fontWeight: FontWeight.w400,
                    color: context.appPalette.ivory,
                  ),
                ),
              ),

              SizedBox(height: 15),

              Container(
                decoration: BoxDecoration(
                  color: context.appPalette.beige,
                  borderRadius: BorderRadius.circular(18),
                  border: Border.all(width: 3, color: context.appPalette.ivory),
                  boxShadow: [
                    BoxShadow(
                      color: context.appPalette.boxshadowcolor,
                      offset: Offset(5, 5),
                      blurRadius: 5,
                    ),
                  ],
                ),

                child: ElevatedButton(
                  onPressed: () => bottomNavIndex.value = 1,

                  style: ButtonStyle(
                    backgroundColor: WidgetStatePropertyAll(context.appPalette.beige),
                    minimumSize: WidgetStatePropertyAll(
                      Size(double.infinity, 53),
                    ),
                    shape: WidgetStatePropertyAll(
                      RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(15),
                      ),
                    ),
                  ),

                  child: Text(
                    localizations.orderDetails,

                    style: TextStyle(
                      shadows: [
                        Shadow(
                          color: context.appPalette.boxshadowcolor,
                          offset: Offset(5, 5),
                          blurRadius: 9,
                        ),
                      ],
                      color: context.appPalette.oak,
                      fontSize: 15,
                      fontFamily: "Cairo",
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
