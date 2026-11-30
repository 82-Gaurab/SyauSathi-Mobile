import 'package:get_it/get_it.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:syau_sewa_mobile/core/services/user_session_service.dart';
import 'package:talker_flutter/talker_flutter.dart';

final getIt = GetIt.instance;

Future<void> setUpDependencies({
  required SharedPreferences preferences,
  required Talker talker,
}) async {
  getIt.registerSingleton(preferences);
  getIt.registerSingleton(talker);

  getIt.registerLazySingleton<UserSessionService>(
    () => UserSessionService(sharedPreferences: getIt<SharedPreferences>()),
  );
}
