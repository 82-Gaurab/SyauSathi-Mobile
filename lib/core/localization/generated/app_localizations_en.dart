// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get helloWorld => 'Hello World';

  @override
  String get appName => 'Syau Sathi';

  @override
  String get appTagline => 'From the Himalayas, into farmers\' hands';

  @override
  String get poweredBy => 'INFOCARE';

  @override
  String get chooseLanguage => 'भाषा छान्नुहोस्';

  @override
  String get chooseLanguageSubtitle => 'Choose your language';

  @override
  String get nepaliLanguage => 'नेपाली';

  @override
  String get englishLanguage => 'English';

  @override
  String get recommendedLanguage => 'सिफारिस गरिएको';

  @override
  String get continueNepali => 'अगाडि बढ्नुहोस्';

  @override
  String get continueEnglish => 'Continue';

  @override
  String get onboardingSkip => 'Skip';

  @override
  String get onboardingDiseaseTitle =>
      'Plant looking sick? Identify it with a picture!';

  @override
  String get onboardingDiseaseDescription =>
      'Take a photo of unusual symptoms on leaves, fruits, or branches to learn about possible diseases and treatments.';

  @override
  String get onboardingExpertTitle => 'Get advice from agricultural experts!';

  @override
  String get onboardingExpertDescription =>
      'Ask questions about plant diseases and farming challenges, and get guidance from experienced agricultural professionals.';

  @override
  String get onboardingSeasonalTitle => 'Get seasonal farming advice!';

  @override
  String get onboardingSeasonalDescription =>
      'Know what to do and when to do it. Get timely recommendations to help manage your orchard throughout the seasons.';

  @override
  String get onboardingNext => 'Next';

  @override
  String get onboardingStart => 'Get started';

  @override
  String get mobileNumberTitle => 'Your Mobile Number';

  @override
  String get mobileNumberSubtitle => 'We will send you a 6-digit code via SMS.';

  @override
  String get mobileNumberLabel => 'Mobile Number';

  @override
  String get mobileNumberPrefix => '977';

  @override
  String get mobileNumberHint => '98XXXXXXXX';

  @override
  String get mobileNumberPrivacy =>
      'Your number will not be shared with anyone.';

  @override
  String get sendOtp => 'Send Code';

  @override
  String get otpTitle => 'Enter Verification Code';

  @override
  String get otpSubtitle =>
      'Enter the 6-digit code sent to your mobile number.';

  @override
  String get otpNotReceived => 'Didn\'t receive the code?';

  @override
  String get otpResendTimer => 'Resend in 0:42';

  @override
  String get verifyOtp => 'Verify';

  @override
  String get orchardStep => 'FINAL STEP';

  @override
  String get orchardTitle => 'Your Orchard';

  @override
  String get orchardSubtitle =>
      'Your district is required. The other details help us provide better recommendations.';

  @override
  String get orchardNameLabel => 'Name';

  @override
  String get orchardNameHint => 'Enter your name';

  @override
  String get districtLabel => 'District *';

  @override
  String get districtDefault => 'Mustang';

  @override
  String get municipalityLabel => 'Municipality';

  @override
  String get municipalityDefault => 'Gharpajhong Rural Municipality';

  @override
  String get treeCountLabel => 'Number of trees (approx.)';

  @override
  String get treeCountHint => '50';

  @override
  String get orchardTypeLabel => 'Orchard Type';

  @override
  String get orchardTraditional => 'Traditional';

  @override
  String get orchardHighDensity => 'High Density';

  @override
  String get orchardOther => 'Other';

  @override
  String get orchardStart => 'Get Started';

  @override
  String get selectDistrict => 'Select district';

  @override
  String get selectDistrictFirst => 'Select a district first';

  @override
  String get selectMunicipality => 'Select Gaunpalika';

  @override
  String get noGaunpalikaAvailable => 'No Gaunpalika listed for this district';
}
