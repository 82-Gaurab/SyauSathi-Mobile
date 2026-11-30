import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syau_sewa_mobile/app/app.dart';
import 'package:syau_sewa_mobile/core/di/dependency_injector.dart';
import 'package:talker_flutter/talker_flutter.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  final talker = TalkerFlutter.init();

  try {
    final sharedPref = await SharedPreferences.getInstance();
    await setUpDependencies(preferences: sharedPref, talker: talker);

    talker.info("Dependencies set up successfull");
    runApp(const MyApp());
  } catch (e, stackTrace) {
    talker.handle(e, stackTrace, "Application Initialization failed");
    rethrow;
  }
}
