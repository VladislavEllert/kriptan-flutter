import 'package:flutter/material.dart';
import 'package:kriptan/common/storage/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

// Read once before runApp: the first frame already has the saved theme and language.
final class SettingsStorage {
  SettingsStorage._(this._prefs);

  final SharedPreferencesWithCache _prefs;

  static Future<SettingsStorage> create() async {
    final prefs = await SharedPreferencesWithCache.create(
      cacheOptions: const SharedPreferencesWithCacheOptions(
        allowList: {StorageKeys.theme, StorageKeys.locale},
      ),
    );
    return SettingsStorage._(prefs);
  }

  ThemeMode get themeMode => switch (_prefs.getString(StorageKeys.theme)) {
    'light' => ThemeMode.light,
    _ => ThemeMode.dark,
  };

  Locale get locale => switch (_prefs.getString(StorageKeys.locale)) {
    'en' => const Locale('en'),
    _ => const Locale('ru'),
  };

  Future<void> saveThemeMode(ThemeMode mode) =>
      _prefs.setString(StorageKeys.theme, mode.name);

  Future<void> saveLocale(Locale locale) =>
      _prefs.setString(StorageKeys.locale, locale.languageCode);
}
