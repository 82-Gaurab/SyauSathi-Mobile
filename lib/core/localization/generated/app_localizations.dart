import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_ne.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('ne'),
  ];

  /// Greeting displayed on the dashboard
  ///
  /// In en, this message translates to:
  /// **'Hello World'**
  String get helloWorld;

  /// No description provided for @appName.
  ///
  /// In en, this message translates to:
  /// **'Syau Sathi'**
  String get appName;

  /// No description provided for @appTagline.
  ///
  /// In en, this message translates to:
  /// **'From the Himalayas, into farmers\' hands'**
  String get appTagline;

  /// No description provided for @poweredBy.
  ///
  /// In en, this message translates to:
  /// **'INFOCARE'**
  String get poweredBy;

  /// No description provided for @chooseLanguage.
  ///
  /// In en, this message translates to:
  /// **'भाषा छान्नुहोस्'**
  String get chooseLanguage;

  /// No description provided for @chooseLanguageSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Choose your language'**
  String get chooseLanguageSubtitle;

  /// No description provided for @nepaliLanguage.
  ///
  /// In en, this message translates to:
  /// **'नेपाली'**
  String get nepaliLanguage;

  /// No description provided for @englishLanguage.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get englishLanguage;

  /// No description provided for @recommendedLanguage.
  ///
  /// In en, this message translates to:
  /// **'सिफारिस गरिएको'**
  String get recommendedLanguage;

  /// No description provided for @continueNepali.
  ///
  /// In en, this message translates to:
  /// **'अगाडि बढ्नुहोस्'**
  String get continueNepali;

  /// No description provided for @continueEnglish.
  ///
  /// In en, this message translates to:
  /// **'Continue'**
  String get continueEnglish;

  /// No description provided for @onboardingSkip.
  ///
  /// In en, this message translates to:
  /// **'Skip'**
  String get onboardingSkip;

  /// No description provided for @onboardingDiseaseTitle.
  ///
  /// In en, this message translates to:
  /// **'Plant looking sick? Identify it with a picture!'**
  String get onboardingDiseaseTitle;

  /// No description provided for @onboardingDiseaseDescription.
  ///
  /// In en, this message translates to:
  /// **'Take a photo of unusual symptoms on leaves, fruits, or branches to learn about possible diseases and treatments.'**
  String get onboardingDiseaseDescription;

  /// No description provided for @onboardingExpertTitle.
  ///
  /// In en, this message translates to:
  /// **'Get advice from agricultural experts!'**
  String get onboardingExpertTitle;

  /// No description provided for @onboardingExpertDescription.
  ///
  /// In en, this message translates to:
  /// **'Ask questions about plant diseases and farming challenges, and get guidance from experienced agricultural professionals.'**
  String get onboardingExpertDescription;

  /// No description provided for @onboardingSeasonalTitle.
  ///
  /// In en, this message translates to:
  /// **'Get seasonal farming advice!'**
  String get onboardingSeasonalTitle;

  /// No description provided for @onboardingSeasonalDescription.
  ///
  /// In en, this message translates to:
  /// **'Know what to do and when to do it. Get timely recommendations to help manage your orchard throughout the seasons.'**
  String get onboardingSeasonalDescription;

  /// No description provided for @onboardingNext.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get onboardingNext;

  /// No description provided for @onboardingStart.
  ///
  /// In en, this message translates to:
  /// **'Get started'**
  String get onboardingStart;

  /// No description provided for @mobileNumberTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Mobile Number'**
  String get mobileNumberTitle;

  /// No description provided for @mobileNumberSubtitle.
  ///
  /// In en, this message translates to:
  /// **'We will send you a 6-digit code via SMS.'**
  String get mobileNumberSubtitle;

  /// No description provided for @mobileNumberLabel.
  ///
  /// In en, this message translates to:
  /// **'Mobile Number'**
  String get mobileNumberLabel;

  /// No description provided for @mobileNumberPrefix.
  ///
  /// In en, this message translates to:
  /// **'977'**
  String get mobileNumberPrefix;

  /// No description provided for @mobileNumberHint.
  ///
  /// In en, this message translates to:
  /// **'98XXXXXXXX'**
  String get mobileNumberHint;

  /// No description provided for @mobileNumberPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Your number will not be shared with anyone.'**
  String get mobileNumberPrivacy;

  /// No description provided for @sendOtp.
  ///
  /// In en, this message translates to:
  /// **'Send Code'**
  String get sendOtp;

  /// No description provided for @otpTitle.
  ///
  /// In en, this message translates to:
  /// **'Enter Verification Code'**
  String get otpTitle;

  /// No description provided for @otpSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Enter the 6-digit code sent to your mobile number.'**
  String get otpSubtitle;

  /// No description provided for @otpNotReceived.
  ///
  /// In en, this message translates to:
  /// **'Didn\'t receive the code?'**
  String get otpNotReceived;

  /// No description provided for @otpResendTimer.
  ///
  /// In en, this message translates to:
  /// **'Resend in 0:42'**
  String get otpResendTimer;

  /// No description provided for @verifyOtp.
  ///
  /// In en, this message translates to:
  /// **'Verify'**
  String get verifyOtp;

  /// No description provided for @orchardStep.
  ///
  /// In en, this message translates to:
  /// **'FINAL STEP'**
  String get orchardStep;

  /// No description provided for @orchardTitle.
  ///
  /// In en, this message translates to:
  /// **'Your Orchard'**
  String get orchardTitle;

  /// No description provided for @orchardSubtitle.
  ///
  /// In en, this message translates to:
  /// **'Your district is required. The other details help us provide better recommendations.'**
  String get orchardSubtitle;

  /// No description provided for @orchardNameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get orchardNameLabel;

  /// No description provided for @orchardNameHint.
  ///
  /// In en, this message translates to:
  /// **'Enter your name'**
  String get orchardNameHint;

  /// No description provided for @districtLabel.
  ///
  /// In en, this message translates to:
  /// **'District *'**
  String get districtLabel;

  /// No description provided for @districtDefault.
  ///
  /// In en, this message translates to:
  /// **'Mustang'**
  String get districtDefault;

  /// No description provided for @municipalityLabel.
  ///
  /// In en, this message translates to:
  /// **'Municipality'**
  String get municipalityLabel;

  /// No description provided for @municipalityDefault.
  ///
  /// In en, this message translates to:
  /// **'Gharpajhong Rural Municipality'**
  String get municipalityDefault;

  /// No description provided for @treeCountLabel.
  ///
  /// In en, this message translates to:
  /// **'Number of trees (approx.)'**
  String get treeCountLabel;

  /// No description provided for @treeCountHint.
  ///
  /// In en, this message translates to:
  /// **'50'**
  String get treeCountHint;

  /// No description provided for @orchardTypeLabel.
  ///
  /// In en, this message translates to:
  /// **'Orchard Type'**
  String get orchardTypeLabel;

  /// No description provided for @orchardTraditional.
  ///
  /// In en, this message translates to:
  /// **'Traditional'**
  String get orchardTraditional;

  /// No description provided for @orchardHighDensity.
  ///
  /// In en, this message translates to:
  /// **'High Density'**
  String get orchardHighDensity;

  /// No description provided for @orchardOther.
  ///
  /// In en, this message translates to:
  /// **'Other'**
  String get orchardOther;

  /// No description provided for @orchardStart.
  ///
  /// In en, this message translates to:
  /// **'Get Started'**
  String get orchardStart;

  /// No description provided for @selectDistrict.
  ///
  /// In en, this message translates to:
  /// **'Select district'**
  String get selectDistrict;

  /// No description provided for @selectDistrictFirst.
  ///
  /// In en, this message translates to:
  /// **'Select a district first'**
  String get selectDistrictFirst;

  /// No description provided for @selectMunicipality.
  ///
  /// In en, this message translates to:
  /// **'Select Gaunpalika'**
  String get selectMunicipality;

  /// No description provided for @noGaunpalikaAvailable.
  ///
  /// In en, this message translates to:
  /// **'No Gaunpalika listed for this district'**
  String get noGaunpalikaAvailable;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'ne'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'ne':
      return AppLocalizationsNe();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
