import 'package:auto_route/auto_route.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/orchard_profile_screen.dart';

import '../widgets/auth_ui_widgets.dart';

@RoutePage()
class OtpVerificationScreen extends StatefulWidget {
  const OtpVerificationScreen({super.key});

  @override
  State<OtpVerificationScreen> createState() => _OtpVerificationScreenState();
}

class _OtpVerificationScreenState extends State<OtpVerificationScreen> {
  final TextEditingController _otpController = TextEditingController();
  final FocusNode _otpFocusNode = FocusNode();

  static const int otpLength = 6;

  String get otp => _otpController.text;

  @override
  void dispose() {
    _otpController.dispose();
    _otpFocusNode.dispose();
    super.dispose();
  }

  void _onOtpChanged(String value) {
    setState(() {});

    if (value.length == otpLength) {
      _otpFocusNode.unfocus();
    }
  }

  void _verifyOtp() {
    if (otp.length != otpLength) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Please enter the complete 6-digit OTP')),
      );
      return;
    }

    // TODO: Call your OTP verification API.
    Navigator.push(
      context,
      MaterialPageRoute(builder: (_) => OrchardProfileScreen()),
    );
  }

  @override
  Widget build(BuildContext context) {
    final localization = AppLocalizations.of(context)!;

    return Scaffold(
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

              const SizedBox(height: 22),

              Text(
                localization.otpTitle,
                style: const TextStyle(
                  fontSize: 25,
                  fontWeight: FontWeight.w700,
                  color: AuthColors.primary,
                ),
              ),

              const SizedBox(height: 6),

              Text(
                localization.otpSubtitle,
                style: const TextStyle(fontSize: 12, color: AuthColors.muted),
              ),

              const SizedBox(height: 24),

              // OTP Input
              GestureDetector(
                onTap: () {
                  _otpFocusNode.requestFocus();
                },
                child: Stack(
                  children: [
                    Row(
                      children: List.generate(otpLength, (index) {
                        final value = otp.length > index ? otp[index] : '';

                        final isActive =
                            otp.length == index && otp.length < otpLength;

                        final hasValue = value.isNotEmpty;

                        return Expanded(
                          child: Container(
                            height: 51,
                            margin: EdgeInsets.only(
                              right: index == otpLength - 1 ? 0 : 7,
                            ),
                            decoration: BoxDecoration(
                              color: hasValue
                                  ? AuthColors.inputBackground
                                  : Colors.white,
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: isActive
                                    ? const Color(0xFFB36B7D)
                                    : hasValue
                                    ? AuthColors.primary
                                    : AuthColors.border,
                                width: hasValue || isActive ? 1.4 : 1,
                              ),
                            ),
                            alignment: Alignment.center,
                            child: Text(
                              value,
                              style: const TextStyle(
                                color: AuthColors.primary,
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ),
                        );
                      }),
                    ),

                    // Hidden input field
                    Positioned.fill(
                      child: Opacity(
                        opacity: 0,
                        child: TextField(
                          controller: _otpController,
                          focusNode: _otpFocusNode,
                          autofocus: true,
                          keyboardType: TextInputType.number,
                          textInputAction: TextInputAction.done,
                          autofillHints: const [AutofillHints.oneTimeCode],
                          inputFormatters: [
                            FilteringTextInputFormatter.digitsOnly,
                            LengthLimitingTextInputFormatter(otpLength),
                          ],
                          onChanged: _onOtpChanged,
                          decoration: const InputDecoration(
                            border: InputBorder.none,
                            counterText: '',
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 15),

              // Resend OTP
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    localization.otpNotReceived,
                    style: const TextStyle(
                      fontSize: 11,
                      color: AuthColors.muted,
                    ),
                  ),

                  Text(
                    localization.otpResendTimer,
                    style: const TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.w700,
                      color: AuthColors.muted,
                    ),
                  ),
                ],
              ),

              Spacer(),
              // button
              Padding(
                padding: const EdgeInsets.fromLTRB(18, 8, 18, 20),
                child: AuthPrimaryButton(
                  text: localization.sendOtp,
                  onPressed: _verifyOtp,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
