# Users — Practice 14: Ship It

The users app from Practices 11–13 (JSONPlaceholder `/users`, offline cache, login, settings, profile photo),
now with an identity, a signing key, environments, an icon, a splash and a release.

- applicationId: `kz.bekzhan.users`
- version: `1.0.1+2`

## Run and build

```
flutter run
flutter run --dart-define=USE_FAKES=true
flutter run --dart-define-from-file=env/local.json
flutter build apk --release --dart-define-from-file=env/prod.json
```

Release with symbols archived in `releases/<version>/`:

```
./tool/release.sh
```

Signing needs `android/key.properties` (gitignored) pointing at the upload key outside the repo:

```
storePassword=…
keyPassword=…
keyAlias=upload
storeFile=/Users/<me>/kbtu-users-release.jks
```

## Pre-release checklist

- [x] 1. applicationId is reverse-domain and mine — `kz.bekzhan.users` in `build.gradle.kts`
- [x] 2. Version comes from pubspec and was bumped — `1.0.1+2`, `versionCode = flutter.versionCode`
- [x] 3. Release signed with my upload key, not debug — `apksigner verify --print-certs` in NOTES.md
- [x] 4. No key or key.properties ever committed — `git log --all --diff-filter=A --name-only | grep -e jks -e key.properties` is empty
- [ ] 5. Upload key backed up off this laptop — place written in NOTES.md
- [x] 6. INTERNET declared in the main manifest — `AndroidManifest.xml`
- [x] 7. Host and environment come from `--dart-define-from-file`, not code — `env/prod.json`, `lib/core/env.dart`
- [x] 8. Debug-only tools hidden in release — `kDebugMode` around the host switch and token copy
- [x] 9. App name and icon are mine, adaptive on Android — `Users`, `assets/icon/`
- [x] 10. Splash on cold start, Android 12 included — `flutter_native_splash`, `assets/splash/`
- [x] 11. Obfuscated build, symbols archived with the APK — `releases/1.0.1+2/symbols/`
- [x] 12. About shows version, build, mode, environment, host and licences — `about_screen.dart`
- [ ] 13. Installed from the file on a real phone over mobile data: first launch, airplane mode, denied camera, rotate, About — `screenshot_about_release.png`
- [ ] 14. GitHub Release with the arm64 APK attached — `screenshot_release_page.png`

## Quality checklist

```
$ flutter analyze
No issues found! (ran in 2.5s)

$ dart format .
Formatted 64 files (0 changed) in 0.16 seconds.

$ flutter test
00:01 +40: All tests passed!

$ ./tool/check_layers.sh
(exit 0)
```
