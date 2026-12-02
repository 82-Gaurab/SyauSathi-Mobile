import 'package:auto_route/auto_route.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/mobile_number_screen.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/orchard_profile_screen.dart';
import 'package:syau_sewa_mobile/features/auth/presentation/screens/otp_verification_screen.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/language_selection_screen.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/onboarding_screen.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/splash_screen.dart';

part 'app_router.gr.dart';

@AutoRouterConfig(replaceInRouteName: 'Screen,Route')
class AppRouter extends RootStackRouter {
  @override
  List<AutoRoute> get routes => [
    AutoRoute(page: SplashRoute.page, initial: true),

    AutoRoute(page: LanguageSelectionRoute.page),
    AutoRoute(page: OnboardingRoute.page),
    AutoRoute(page: MobileNumberRoute.page),
    AutoRoute(page: OtpVerificationRoute.page),
    AutoRoute(page: OrchardProfileRoute.page),
  ];
}
