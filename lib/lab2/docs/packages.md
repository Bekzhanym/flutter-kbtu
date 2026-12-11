# Packages — one verdict each

Checked on pub.dev on 2026-11-26. Order: publisher → last release → platforms → points → dependencies → licence.
★ = Flutter Favorite. `pubspec.lock` is committed, so every build resolves the same versions.

## dependencies

- **http** `^1.6.0` — verified publisher dart.dev, released November 2025, all six platforms, 160/160, depends on async, meta and web, BSD-3-Clause; the only package that talks to the network, imported only in `core/api/api_client.dart`.
- **provider** `^6.1.5+1` — verified publisher dash-overflow.net ★, released August 2025, all six platforms, 150/160, depends on collection and nested, MIT; one ChangeNotifier per feature.
- **get_it** `^9.3.0` — verified publisher flutter-it.dev, released September 2026, all six platforms, 160/160, depends on async, collection and meta, MIT; registrations live only in `main.dart`.
- **url_launcher** `^6.3.3` — verified publisher flutter.dev ★, released October 2026, all six platforms, 160/160, only its own platform packages, BSD-3-Clause; opens the country links, result `bool` always checked.
- **shared_preferences** `^2.5.6` — verified publisher flutter.dev ★, released October 2026, all six platforms, 160/160, only its own platform packages, BSD-3-Clause; dark mode, default region, avatar path — nothing secret.
- **flutter_secure_storage** `^11.2.0` — verified publisher steenbakker.dev (community), released September 2026, all six platforms, 160/160, depends on meta, BSD-3-Clause; the sign-in token, Keychain / Keystore.
- **path_provider** `^2.1.6` — verified publisher flutter.dev ★, released June 2026, five platforms (no web), 160/160, only its own platform packages, BSD-3-Clause; Documents for `countries.json` and `avatar.jpg`, never Temporary.
- **image_picker** `^1.2.4` — verified publisher flutter.dev, released October 2026, all six platforms, 160/160, only its own platform packages, Apache-2.0 / BSD-3-Clause; the profile photo, `null` on Cancel is handled.
- **permission_handler** `^13.0.2` — verified publisher baseflow.com, released September 2026, four platforms (Android, iOS, Windows, web), 160/160, depends on meta, MIT; the camera permission at the tap. Needs `compileSdk = 37` on Android.
- **package_info_plus** `^10.2.2` — verified publisher fluttercommunity.dev ★, released October 2026, all six platforms, 150/160, depends on clock, ffi, http, path, win32 and others, BSD-3-Clause; version and build number on the About screen.
- **cupertino_icons** `^1.0.8` — verified publisher flutter.dev, latest 2.0.0 (September 2026), all six platforms, 160/160, no dependencies, MIT; kept on 1.x because the caret refuses a new major on its own.

## dev_dependencies

- **flutter_lints** `^6.0.0` — verified publisher flutter.dev, released May 2025, 160/160, depends on lints, BSD-3-Clause; plus `unawaited_futures` and `avoid_print` in `analysis_options.yaml`.
- **shared_preferences_platform_interface** `^2.4.2` — verified publisher flutter.dev, released March 2026, 150/160, depends on plugin_platform_interface, BSD-3-Clause; only for `InMemorySharedPreferencesAsync` in tests.
