import 'package:material_ui/material_ui.dart';
import 'package:sanad/features/provider/data/models/provider_model.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class Providerinfo extends StatelessWidget {
  const Providerinfo({super.key, required this.profile});

  final ProviderModel profile;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,

      padding: EdgeInsets.all(20),

      decoration: BoxDecoration(
        color: context.appPalette.maroon,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(width: 3, color: context.appPalette.beige),
        boxShadow: [
          BoxShadow(
            color: context.appPalette.boxshadowcolor,
            offset: Offset(5, 5),
            blurRadius: 5,
          ),
        ],
      ),

      child: Column(
        spacing: 15,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,

            children: [
              SvgPicture.asset(
                'assets/icons/washing-machine.svg',
                color: context.appPalette.champagane,
                height: 35,
              ),

              Container(
                width: 180,
                height: 24,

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

                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,

                  children: [
                    Text(
                      " ●",
                      style: TextStyle(
                        color: context.appPalette.rust,
                        fontSize: 17,
                        shadows: [
                          Shadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 5,
                          ),
                        ],
                      ),
                    ),

                    Text(
                      localizations!.availableForRequests,

                      style: TextStyle(
                        shadows: [
                          Shadow(
                            color: context.appPalette.boxshadowcolor,
                            offset: Offset(5, 5),
                            blurRadius: 5,
                          ),
                        ],
                        color: context.appPalette.darkTeal,
                        fontSize: 11,
                        fontFamily: "Cairo",
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              profile.categoryName ?? '',
              style: TextStyle(
                shadows: [
                  Shadow(
                    color: context.appPalette.boxshadowcolor,
                    offset: Offset(7, 7),
                    blurRadius: 8,
                  ),
                ],
                fontSize: 25,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w700,
                color: context.appPalette.cream,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              profile.cityName ?? '',
              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.cream,
              ),
            ),
          ),

          Container(
            alignment: AlignmentDirectional.centerEnd,

            child: Text(
              localizations.providerWorkHours,
              style: TextStyle(
                fontSize: 12,
                fontFamily: "Cairo",
                fontWeight: FontWeight.w400,
                color: context.appPalette.cream,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
