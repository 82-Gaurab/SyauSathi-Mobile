import 'package:flutter/material.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/onboarding_item.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/widgets/onboarding_image_placeholder.dart';

class OnboardItemWidget extends StatelessWidget {
  final OnboardItem item;
  final int currentPage;
  final VoidCallback onSkip;
  final String skipText;

  const OnboardItemWidget({
    super.key,
    required this.item,
    required this.currentPage,
    required this.onSkip,
    required this.skipText,
  });

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 18),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Skip button
          Align(
            alignment: Alignment.topRight,
            child: TextButton(
              onPressed: onSkip,
              child: Text(
                skipText,
                style: const TextStyle(
                  color: Color(0xFF77766E),
                  fontSize: 13,
                  fontWeight: FontWeight.w600,
                ),
              ),
            ),
          ),

          SizedBox(height: screenHeight * 0.015),

          // Main illustration placeholder
          Center(child: OnboardingImagePlaceholder(size: screenHeight * 0.28)),

          SizedBox(height: screenHeight * 0.035),

          // Page indicator
          Row(
            children: List.generate(3, (index) {
              final isSelected = currentPage == index;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.only(right: 7),
                height: 7,
                width: isSelected ? 23 : 8,
                decoration: BoxDecoration(
                  color: isSelected
                      ? const Color(0xFFA71936)
                      : const Color(0xFFE4DCCB),
                  borderRadius: BorderRadius.circular(10),
                ),
              );
            }),
          ),

          const SizedBox(height: 14),

          // Title
          Text(
            item.title,
            style: const TextStyle(
              color: Color(0xFF1E3B2F),
              fontSize: 24,
              height: 1.35,
              fontWeight: FontWeight.w700,
            ),
          ),

          const SizedBox(height: 12),

          // Subtitle
          Text(
            item.subTitle,
            style: const TextStyle(
              color: Color(0xFF6F6D65),
              fontSize: 14,
              height: 1.65,
            ),
          ),

          const Spacer(),

          // Bottom illustration placeholder
          Center(child: OnboardingImagePlaceholder(size: screenHeight * 0.13)),

          const SizedBox(height: 12),
        ],
      ),
    );
  }
}
