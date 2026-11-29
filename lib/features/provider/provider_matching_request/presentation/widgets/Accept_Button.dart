import 'package:material_ui/material_ui.dart';
import 'package:sanad/core/constants/colors.dart';
import 'package:sanad/l10n/app_localizations.dart';

class AcceptButton extends StatelessWidget {
  const AcceptButton({super.key, required this.onPressed});

  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    final localizations = AppLocalizations.of(context);
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(18),

        boxShadow: [
          BoxShadow(color: context.appPalette.boxshadowcolor, offset: Offset(5, 5), blurRadius: 5),
        ],
      ),

      child: ElevatedButton(
        onPressed: onPressed,

        style: ButtonStyle(
          backgroundColor: WidgetStatePropertyAll(context.appPalette.rust),

          minimumSize: WidgetStatePropertyAll(Size(double.infinity, 53)),
          shape: WidgetStatePropertyAll(
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(15)),
          ),
        ),

        child: Text(
          localizations!.acceptRequestButton,

          style: TextStyle(
            shadows: [
              Shadow(
                color: context.appPalette.boxshadowcolor,
                offset: Offset(5, 5),
                blurRadius: 9,
              ),
            ],
            color: context.appPalette.stoneWhite,
            fontSize: 15,
            fontFamily: "Cairo",
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    );
  }
}
