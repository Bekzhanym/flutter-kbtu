import 'package:flutter/foundation.dart';
import 'package:kbtu_canteen/core/storage/storage_keys.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._prefs, {required this._dark, this._lastCategory});

  final SharedPreferencesAsync _prefs;

  bool _dark;
  String? _lastCategory;

  bool get dark => _dark;
  String? get lastCategory => _lastCategory;

  Future<void> setDark(bool v) async {
    _dark = v;
    notifyListeners();
    await _prefs.setBool(StorageKeys.darkMode, v);
  }

  Future<void> setLastCategory(String category) async {
    if (category == _lastCategory) return;
    _lastCategory = category;
    await _prefs.setString(StorageKeys.lastCategory, category);
  }

  Future<void> markOnboardingSeen() =>
      _prefs.setBool(StorageKeys.onboardingSeen, true);
}
