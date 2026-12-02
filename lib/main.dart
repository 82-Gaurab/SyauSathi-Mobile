import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syau_sewa_mobile/app/app.dart';
import 'package:syau_sewa_mobile/app/routes/app_navigator.dart';
import 'package:syau_sewa_mobile/app/routes/app_router.dart';
import 'package:syau_sewa_mobile/core/di/dependency_injector.dart';
import 'package:talker_flutter/talker_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final talker = TalkerFlutter.init();

  try {
    final appRouter = AppRouter();

    AppNavigator.init(appRouter.navigatorKey);

    final sharedPref = await SharedPreferences.getInstance();
    await setUpDependencies(preferences: sharedPref, talker: talker);

    talker.info("Dependencies set up successfull");
    runApp(MyApp(appRouter: appRouter));
  } catch (e, stackTrace) {
    talker.handle(e, stackTrace, "Application Initialization failed");
    rethrow;
  }
}
