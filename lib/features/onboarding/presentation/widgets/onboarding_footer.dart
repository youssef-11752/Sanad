import 'package:flutter/material.dart';
import '../../../../core/constants/colors.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';
import 'package:sanad/core/utils/arabic_format.dart';

class OnboardingFooter extends StatelessWidget {
  final int currentIndex; // to know the current index
  final int totalPages; // to nknow the total page number

  const OnboardingFooter({
    super.key,
    required this.currentIndex,
    required this.totalPages,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 16),
      child: Text(
        // if there is 3 pages and i am i page 1 so "step 1 of 3" appears
        context.l10n.onboardingStepOf(ar(currentIndex + 1), ar(totalPages)),
        style: const TextStyle(
          fontSize: 14,
          color: DimGray,
        ),
      ),
    );
  }
}
