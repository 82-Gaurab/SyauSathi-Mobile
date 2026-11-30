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
}
