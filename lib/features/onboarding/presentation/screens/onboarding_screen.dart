import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:sanad/features/onboarding/data/model/onboarding_model.dart';
import 'package:sanad/features/onboarding/presentation/widgets/onboarding_appbar.dart';
import 'package:sanad/features/onboarding/presentation/widgets/onboarding_btn.dart';
import 'package:sanad/features/onboarding/presentation/widgets/onboarding_footer.dart';
import 'package:sanad/features/onboarding/presentation/widgets/onboarding_indicator.dart';
import 'package:sanad/features/onboarding/presentation/widgets/onboarding_page.dart';
import 'package:sanad/core/l10n/l10n_helper.dart';

class OnboardingScreen extends StatefulWidget {
  const OnboardingScreen({super.key});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreenState();
}

class _OnboardingScreenState extends State<OnboardingScreen> {
  // initial index for the start
  int currentIndex = 0;
// page controller that controls going from screen to another one
  final PageController pageController = PageController();
// list of data for the three screens
  List<OnboardingModel> get onboardingPages => [
    OnboardingModel(
      title: context.l10n.onboardingTitle1,
      description:
          context.l10n.onboardingDesc1,
      image: "assets/images/كل صنعة لها سند.png",
      badge: context.l10n.onboardingBadge,
    ),
    OnboardingModel(
      title: context.l10n.onboardingTitle2,
      description:
          context.l10n.onboardingDesc2,
      image: "assets/images/أهل خبرة قريبين منك.png",
      badge: context.l10n.onboardingBadge,
    ),
    OnboardingModel(
      title: context.l10n.onboardingTitle3,
      description:
          context.l10n.onboardingDesc3,
      image: "assets/images/من أول طلب , لحد ما تطمن.png",
      badge: context.l10n.onboardingBadge,
    ),
  ];
// function that run when i press to go to the next page
  void nextPage() {
  if (currentIndex < onboardingPages.length - 1) {
    pageController.nextPage(
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  } else {
    context.go('/loginUser');
  }
}
// skip function that runs when we press skip btn
  void skipOnboarding() {
    pageController.animateToPage(
      onboardingPages.length - 1,
      duration: const Duration(milliseconds: 300),
      curve: Curves.easeInOut,
    );
  }
// to delete the controller from memory when we go out from the page
  @override
  void dispose() {
    pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color.fromARGB(255, 251, 245, 231),
      body: SafeArea(
        child: Column(
          children: [ 
            // calling appbat widget
            OnboardingAppbar(
              onSkip: skipOnboarding, // calling skip function
              currentIndex: currentIndex, // calling currentindex 
            ),

            Expanded(
              child: PageView(
                controller: pageController,
                reverse: context.isArabic, // pages move right to left in Arabic
                // change the index of the page when we go to another one
                onPageChanged: (index) {
                  setState(() {
                    currentIndex = index; // reasign the index
                  });
                },
                // convert the onboarding list into widgets then convert it again to list
                children: onboardingPages.map((page) {
                  return OnboardingPage(model: page); 
                }).toList(),
              ),
            ),
            // calling indicator widget
            OnboardingIndicator(
              currentIndex: currentIndex,
              totalPages: onboardingPages.length, // totla length for the pages "3"
            ),

            SizedBox(height: 18),
            // calling btn for the next page then for start "at the last page"
            OnboardingBtn(
              onPressed: nextPage, // calling next function
              isLastPage: currentIndex == onboardingPages.length - 1, 
            ),
            // calling footer part that tells us which step are we in now
            OnboardingFooter(
              currentIndex: currentIndex, 
              totalPages: onboardingPages.length, // total length of the pages "3"
            ),
          ],
        ),
      ),
    );
  }
}
