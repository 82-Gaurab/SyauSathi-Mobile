import 'package:flutter/material.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/mobile_number_screen.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/onboarding_item.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/widgets/onboarding_page_content.dart';

class OnboardingScreen extends StatefulWidget {
  final VoidCallback? onFinished;

  const OnboardingScreen({super.key, this.onFinished});

  @override
  State<OnboardingScreen> createState() => _OnboardingScreensState();
}

class _OnboardingScreensState extends State<OnboardingScreen> {
  int _currentPage = 0;

  final PageController _pageController = PageController();

  static const Color _backgroundColor = Color(0xFFF5F1E7);
  static const Color _primaryColor = Color(0xFF1E3B2F);

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  void _next() {
    if (_currentPage < 2) {
      _pageController.nextPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    } else {
      Navigator.push(
        context,
        MaterialPageRoute(builder: (_) => MobileNumberScreen()),
      );
    }
  }

  void _previous() {
    if (_currentPage > 0) {
      _pageController.previousPage(
        duration: const Duration(milliseconds: 300),
        curve: Curves.easeInOut,
      );
    }
  }

  void _skip() {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => MobileNumberScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    final List<OnboardItem> pages = [
      OnboardItem(
        title: localization.onboardingDiseaseTitle,
        subTitle: localization.onboardingDiseaseDescription,
        imgUrl: '',
      ),
      OnboardItem(
        title: localization.onboardingExpertTitle,
        subTitle: localization.onboardingExpertDescription,
        imgUrl: '',
      ),
      OnboardItem(
        title: localization.onboardingSeasonalTitle,
        subTitle: localization.onboardingSeasonalDescription,
        imgUrl: '',
      ),
    ];

    return Scaffold(
      backgroundColor: _backgroundColor,
      body: SafeArea(
        child: Column(
          children: [
            // Onboarding pages
            Expanded(
              child: PageView.builder(
                controller: _pageController,
                itemCount: pages.length,
                onPageChanged: (value) {
                  setState(() {
                    _currentPage = value;
                  });
                },
                itemBuilder: (context, index) {
                  return OnboardItemWidget(
                    item: pages[index],
                    currentPage: _currentPage,
                    skipText: localization.onboardingSkip,
                    onSkip: _skip,
                  );
                },
              ),
            ),

            // Bottom navigation buttons
            Padding(
              padding: const EdgeInsets.fromLTRB(18, 0, 18, 20),
              child: Row(
                children: [
                  // Previous button
                  if (_currentPage > 0) ...[
                    SizedBox(
                      height: 50,
                      width: 50,
                      child: OutlinedButton(
                        onPressed: _previous,
                        style: OutlinedButton.styleFrom(
                          foregroundColor: _primaryColor,
                          side: const BorderSide(color: Color(0xFF789083)),
                          shape: const CircleBorder(),
                          padding: EdgeInsets.zero,
                        ),
                        child: const Icon(Icons.chevron_left, size: 25),
                      ),
                    ),
                    const SizedBox(width: 10),
                  ],

                  // Next / Get Started button
                  Expanded(
                    child: SizedBox(
                      height: 50,
                      child: ElevatedButton(
                        onPressed: _next,
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _primaryColor,
                          foregroundColor: Colors.white,
                          elevation: 0,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(30),
                          ),
                        ),
                        child: Text(
                          _currentPage == pages.length - 1
                              ? localization.onboardingStart
                              : localization.onboardingNext,
                          style: const TextStyle(
                            fontSize: 15,
                            fontWeight: FontWeight.w700,
                          ),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
