import 'package:flutter/material.dart';
import 'package:kriptan/app.dart';
import 'package:kriptan/common/network/dio_client.dart';
import 'package:kriptan/common/storage/settings_storage.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  // Read before runApp so the first frame already has the saved theme and language.
  final settings = await SettingsStorage.create();
  runApp(
    App(
      settings: settings,
      prefs: SharedPreferencesAsync(),
      dio: DioClient.create(),
    ),
  );
}
