import 'package:flutter/material.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/otp_verification_screen.dart';

import '../widgets/auth_ui_widgets.dart';

class MobileNumberScreen extends StatelessWidget {
  const MobileNumberScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
      backgroundColor: AuthColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 17),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const SizedBox(height: 14),

              AuthBackButton(
                onPressed: () {
                  Navigator.pop(context);
                },
              ),

              const SizedBox(height: 20),

              Text(
                localization.mobileNumberTitle,
                style: const TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.w700,
                  color: AuthColors.primary,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                localization.mobileNumberSubtitle,
                style: const TextStyle(fontSize: 12, color: AuthColors.muted),
              ),

              const SizedBox(height: 22),

              Text(
                localization.mobileNumberLabel,
                style: const TextStyle(
                  fontSize: 12,
                  color: AuthColors.primary,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 9),

              // Mobile number input
              Container(
                height: 51,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  border: Border.all(color: AuthColors.primary, width: 1.2),
                ),
                child: Row(
                  children: [
                    Container(
                      height: double.infinity,
                      padding: const EdgeInsets.symmetric(horizontal: 12),
                      decoration: const BoxDecoration(
                        color: AuthColors.inputBackground,
                        borderRadius: BorderRadius.horizontal(
                          left: Radius.circular(14),
                        ),
                      ),
                      alignment: Alignment.center,
                      child: Text(
                        '+${localization.mobileNumberPrefix}',
                        style: TextStyle(
                          fontSize: 14,
                          fontWeight: FontWeight.w700,
                          color: AuthColors.primary,
                        ),
                      ),
                    ),

                    Expanded(
                      child: TextField(
                        keyboardType: TextInputType.phone,
                        decoration: InputDecoration(
                          hintText: localization.mobileNumberHint,
                          hintStyle: const TextStyle(
                            color: Color(0xFF333333),
                            fontSize: 17,
                            fontWeight: FontWeight.w700,
                          ),
                          border: InputBorder.none,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 12,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Privacy information
              Container(
                width: double.infinity,
                padding: const EdgeInsets.symmetric(
                  horizontal: 12,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: AuthColors.inputBackground,
                  borderRadius: BorderRadius.circular(13),
                ),
                child: Row(
                  children: [
                    const Icon(
                      Icons.shield_outlined,
                      color: Color(0xFF83947C),
                      size: 17,
                    ),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        localization.mobileNumberPrivacy,
                        style: const TextStyle(
                          fontSize: 11,
                          color: AuthColors.muted,
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              Spacer(),
              // button
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
                child: AuthPrimaryButton(
                  text: localization.sendOtp,
                  onPressed: () => Navigator.push(
                    context,
                    MaterialPageRoute(builder: (_) => OtpVerificationScreen()),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
