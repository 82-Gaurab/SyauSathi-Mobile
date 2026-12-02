import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:get_it/get_it.dart';
import 'package:syau_sewa_mobile/app/routes/app_router.dart';
import 'package:syau_sewa_mobile/core/localization/generated/app_localizations.dart';
import 'package:syau_sewa_mobile/core/services/user_session_service.dart';
import 'package:syau_sewa_mobile/l10n/l10n.dart';
import 'package:talker_flutter/talker_flutter.dart';

class MyApp extends StatelessWidget {
  final AppRouter appRouter;
  const MyApp({super.key, required this.appRouter});

  @override
  Widget build(BuildContext context) {
    final talker = TalkerFlutter.init();
    final _session = GetIt.instance<UserSessionService>();
    final _language = _session.getLanguage();

    talker.info("App language fetched: $_language");
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,
      locale: Locale(_language),
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: L10n.all,
      routerConfig: appRouter.config(),
    );
  }
}
