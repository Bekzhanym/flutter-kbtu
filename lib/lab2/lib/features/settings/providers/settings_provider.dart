import 'package:flutter/foundation.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trip_planner/core/storage/storage_keys.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';

class SettingsProvider extends ChangeNotifier {
  SettingsProvider(this._prefs, {required this._dark, this._region});

  final SharedPreferencesAsync _prefs;

  bool _dark;
  CountryRegion? _region;

  bool get dark => _dark;
  CountryRegion? get region => _region;

  Future<void> setDark(bool v) async {
    _dark = v;
    notifyListeners();
    await _prefs.setBool(StorageKeys.darkMode, v);
  }

  Future<void> setRegion(CountryRegion? r) async {
    _region = r;
    notifyListeners();
    if (r == null) {
      await _prefs.remove(StorageKeys.defaultRegion);
    } else {
      await _prefs.setString(StorageKeys.defaultRegion, r.name);
    }
  }
}
