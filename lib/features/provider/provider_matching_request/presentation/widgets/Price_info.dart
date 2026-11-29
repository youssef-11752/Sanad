import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/utils/formatters.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class PriceInfo extends StatelessWidget {
  const PriceInfo({super.key, required this.fee, required this.customerName});

  final String? fee;
  final String customerName;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      width: double.infinity,
      height: 119,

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
              localizations!.visitFee(
                formatMoney(fee, locale: localizations.localeName),
              ),

              style: TextStyle(
                fontSize: 18,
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
              localizations.inspectionOnly(customerName),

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
