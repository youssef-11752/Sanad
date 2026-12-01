import 'package:flutter/material.dart';

import '../../../../../core/constants/colors.dart';
import '../../../../../l10n/app_localizations.dart';

class HomeHeader extends StatelessWidget {
  const HomeHeader({
    super.key,
    this.onSearchChanged,
    required this.onNotificationsTap,
    this.onAssistantTap,
  });

  final ValueChanged<String>? onSearchChanged;
  final VoidCallback onNotificationsTap;
  final VoidCallback? onAssistantTap;

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final isArabic = Localizations.localeOf(context).languageCode == 'ar';
    return Column(
      children: [
        Row(
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          children: [
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                InkWell(
                  onTap: onNotificationsTap,
                  borderRadius: BorderRadius.circular(8),
                  child: Container(
                    width: 38,
                    height: 38,
                    decoration: BoxDecoration(
                      color: context.appPalette.rust,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Icon(
                      Icons.notifications_none_rounded,
                      color: context.appPalette.seaShell,
                      size: 20,
                    ),
                  ),
                ),
                if (onAssistantTap != null) ...[
                  const SizedBox(width: 8),
                  InkWell(
                    onTap: onAssistantTap,
                    borderRadius: BorderRadius.circular(8),
                    child: Container(
                      width: 38,
                      height: 38,
                      decoration: BoxDecoration(
                        color: context.appPalette.darkTeal,
                        borderRadius: BorderRadius.circular(8),
                      ),
                      child: Icon(
                        Icons.smart_toy_outlined,
                        color: context.appPalette.seaShell,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ],
            ),

            Spacer(),

            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.homeAddressTitle,
                  style: TextStyle(
                    fontSize: 16,
                    color: context.appPalette.dimGray,
                  ),
                ),
                SizedBox(height: 3),
                Text(
                  l10n.homeAddressLocation,
                  style: TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    color: context.appPalette.darkTeal,
                  ),
                ),
              ],
            ),

            SizedBox(width: 10),

            Icon(
              Icons.location_on_outlined,
              color: context.appPalette.darkTeal,
              size: 26,
            ),
          ],
        ),

        SizedBox(height: 16),

        TextField(
          onChanged: onSearchChanged,
          textDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
          decoration: InputDecoration(
            hintText: l10n.homeSearchHint,
            hintTextDirection: isArabic ? TextDirection.rtl : TextDirection.ltr,
            hintStyle: TextStyle(
              fontSize: 12,
              color: context.appPalette.dimGray,
            ),
            prefixIcon: Icon(
              Icons.search_rounded,
              color: context.appPalette.darkTeal,
              size: 22,
            ),
            filled: true,
            fillColor: context.appPalette.cream,
            contentPadding: const EdgeInsets.symmetric(
              vertical: 13,
              horizontal: 14,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(13),
              borderSide: BorderSide(color: context.appPalette.dimGray),
            ),
          ),
        ),
      ],
    );
  }
}
