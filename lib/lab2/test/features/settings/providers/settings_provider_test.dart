import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:trip_planner/core/storage/storage_keys.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';
import 'package:trip_planner/features/settings/providers/settings_provider.dart';

void main() {
  late SharedPreferencesAsync prefs;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    prefs = SharedPreferencesAsync();
  });

  test('setDark: the screen first, then the disk', () async {
    final s = SettingsProvider(prefs, dark: false);
    var notified = 0;
    s.addListener(() => notified++);

    final write = s.setDark(true);
    expect(notified, 1);
    await write;
    expect(await prefs.getBool(StorageKeys.darkMode), isTrue);
  });

  test('a region is stored by name; null removes the key', () async {
    final s = SettingsProvider(prefs, dark: false);
    await s.setRegion(CountryRegion.asia);
    expect(await prefs.getString(StorageKeys.defaultRegion), 'asia');
    expect(
      CountryRegion.fromName(await prefs.getString(StorageKeys.defaultRegion)),
      CountryRegion.asia,
    );

    await s.setRegion(null);
    expect(await prefs.containsKey(StorageKeys.defaultRegion), isFalse);
  });

  test('an unknown stored name reads as no region', () {
    expect(CountryRegion.fromName('atlantis'), isNull);
    expect(CountryRegion.fromName(null), isNull);
  });
}
