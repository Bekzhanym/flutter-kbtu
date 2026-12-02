import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:week14/core/constants/storage_keys.dart';
import 'package:week14/core/env.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider(
    this._prefs, {
    required this._dark,
    this._city,
    this.apiHost = Env.host,
  });

  final SharedPreferencesAsync _prefs;
  final String apiHost;

  bool _dark;
  String? _city;

  bool get dark => _dark;
  String? get city => _city;

  Future<void> setDark(bool v) async {
    _dark = v;
    notifyListeners();
    await _prefs.setBool(StorageKeys.darkMode, v);
  }

  Future<void> setCity(String? c) async {
    _city = c;
    notifyListeners();
    if (c == null) {
      await _prefs.remove(StorageKeys.cityFilter);
    } else {
      await _prefs.setString(StorageKeys.cityFilter, c);
    }
  }

  Future<void> setDevHost(String? host) async {
    if (host == null || host.trim().isEmpty) {
      await _prefs.remove(StorageKeys.devApiHost);
    } else {
      await _prefs.setString(StorageKeys.devApiHost, host.trim());
    }
  }
}
