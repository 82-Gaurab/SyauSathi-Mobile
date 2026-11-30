import 'package:flutter/material.dart';

class OnboardingImagePlaceholder extends StatelessWidget {
  final double size;

  const OnboardingImagePlaceholder({super.key, required this.size});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: size,
      width: size,
      decoration: BoxDecoration(
        color: Colors.white,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0xFFE9E0D1), width: 2),
      ),
      child: const Center(
        child: Icon(Icons.image_outlined, size: 58, color: Color(0xFFB9B4A8)),
      ),
    );
  }
}
