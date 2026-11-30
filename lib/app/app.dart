import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';
import 'package:syau_sewa_mobile/core/services/user_session_service.dart';
import 'package:syau_sewa_mobile/features/onboarding/presentation/screens/splash_screen.dart';
import 'package:syau_sewa_mobile/l10n/l10n.dart';
import 'package:talker_flutter/talker_flutter.dart';

class MyApp extends StatelessWidget {
  const new({super.key});

  @override
  Widget build(BuildContext context) {
    final talker = TalkerFlutter.init();
    final _session = GetIt.instance<UserSessionService>();
    final _language = _session.getLanguage();

    talker.info("App language fetched: $_language");
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      locale: Locale(_language),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: L10n.all,
      home: Scaffold(body: SafeArea(child: SplashScreen())),
    );
  }
}
