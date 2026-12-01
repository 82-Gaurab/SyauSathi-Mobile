import 'package:flutter/material.dart';

class AuthColors {
  static const Color background = Color(0xFFF5F1E7);
  static const Color primary = Color(0xFF24483A);
  static const Color burgundy = Color(0xFFA71936);
  static const Color muted = Color(0xFF85847D);
  static const Color border = Color(0xFFE9E5DB);
  static const Color inputBackground = Color(0xFFF5F2E9);
}

class AuthScreenShell extends StatelessWidget {
  final Widget child;
  final Widget? bottomButton;

  const AuthScreenShell({super.key, required this.child, this.bottomButton});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AuthColors.background,
      body: SafeArea(
        child: Container(
          margin: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(28),
          ),
          child: Column(
            children: [
              Expanded(child: child),
              if (bottomButton != null)
                Padding(
                  padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
                  child: bottomButton!,
                ),
            ],
          ),
        ),
      ),
    );
  }
}

class AuthPrimaryButton extends StatelessWidget {
  final String text;
  final VoidCallback? onPressed;

  const AuthPrimaryButton({super.key, required this.text, this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: AuthColors.burgundy,
          foregroundColor: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(30),
          ),
        ),
        child: Text(
          text,
          style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w700),
        ),
      ),
    );
  }
}

class AuthBackButton extends StatelessWidget {
  final VoidCallback onPressed;
  const AuthBackButton({super.key, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: const Icon(Icons.chevron_left, color: Color(0xFF333333), size: 27),
    );
  }
}

class AuthInputField extends StatelessWidget {
  final String label;
  final String? hint;
  final Widget? suffixIcon;
  final TextInputType? keyboardType;

  const AuthInputField({
    super.key,
    required this.label,
    this.hint,
    this.suffixIcon,
    this.keyboardType,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: const TextStyle(
            color: AuthColors.primary,
            fontSize: 12,
            fontWeight: FontWeight.w600,
          ),
        ),
        const SizedBox(height: 8),
        SizedBox(
          height: 45,
          child: TextField(
            keyboardType: keyboardType,
            decoration: InputDecoration(
              hintText: hint,
              hintStyle: const TextStyle(
                color: Color(0xFF77766E),
                fontSize: 13,
              ),
              contentPadding: const EdgeInsets.symmetric(
                horizontal: 14,
                vertical: 12,
              ),
              suffixIcon: suffixIcon,
              enabledBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(color: AuthColors.border),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(15),
                borderSide: const BorderSide(
                  color: AuthColors.primary,
                  width: 1.3,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
