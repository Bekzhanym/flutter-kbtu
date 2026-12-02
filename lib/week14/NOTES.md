# Practice 14 — Notes

## Level 1 — identity and version

`applicationId` and `namespace` are `kz.bekzhan.users` (iOS bundle id the same). `minSdk`, `targetSdk`,
`versionCode` and `versionName` come from `flutter.*`, so `pubspec.yaml` is the only place a version is typed.

`version: 1.0.1+2` has two halves:

- **`1.0.1`** — the version name (`versionName` / `CFBundleShortVersionString`). It is for **people**: the store
  page, the About screen, a bug report. It follows semver and may stay the same between two test uploads.
- **`2`** — the build number (`versionCode` / `CFBundleVersion`). It is for **the store**: an integer that must
  go **up on every upload**, or Google Play and App Store Connect reject the file.

The About screen shows `1.0.1 (2) · debug · local · jsonplaceholder.typicode.com`.
Hard-coding `versionCode = 1` in Gradle would freeze the build number whatever pubspec says — the third-upload
rejection from the lecture. It stays `flutter.versionCode`.

## Level 2 — the key

`.gitignore` got `*.jks`, `*.keystore`, `android/key.properties`, `env/*.local.json` in its own commit
before any key existed. `build.gradle.kts` loads `key.properties` into `keystoreProperties`,
creates `signingConfigs.release` and uses it in `buildTypes.release` with `isMinifyEnabled = true` —
not `getByName("debug")`.

Key backup: **TODO (me): where the backup of `~/upload-keystore.jks` lives (not the password).**

Signature check (`keytool -printcert -jarfile` prints "Not a signed jar file" because with minSdk 24+ the APK
is signed with scheme v2 only; `apksigner` reads it):

```
$ apksigner verify --print-certs -v releases/1.0.1+2/users-1.0.1+2-arm64.apk
Verifies
Verified using v2 scheme (APK Signature Scheme v2): true
Signer #1 certificate DN: CN=Bekzhan, OU=Talap, O=Talap, L=Almaty, ST=Almaty, C=KZ
Signer #1 certificate SHA-256 digest: f97b153ea4084ac19bb34d33f4a5dd34f38b9c7e0a137118afa6b350f7387543
```

The key is `~/kbtu-users-release.jks` (alias `upload`), outside the repository.

**If the key and applicationId had been committed:** a classmate could sign their own APK as
`kz.bekzhan.users` with my key, and every phone with my app would accept it as an update — their code with
my app's data and permissions. **Play App Signing** changes that: Google keeps the real app-signing key, mine
is only the upload key, so a leaked upload key can be reset through Play support and cannot sign what users
install. **Scrubbing a file from history:**

```
git filter-repo --invert-paths --path android/key.properties
git push --force --all
```

(then treat the key as burnt anyway — anyone who cloned before the push still has it).

## Level 3 — environments

`lib/core/env.dart` is the only file with `fromEnvironment` (checked by `tool/check_layers.sh`).
`injection_container.dart` picks `FakeUserRepository` when `USE_FAKES=true` and gives `ApiClient` the host.

**Why the developer host switch cannot use `fromEnvironment`:** `fromEnvironment` is a compile-time constant —
the value is baked into the binary at build time, so a tester holding an installed APK cannot change it.
A runtime choice has to live in storage (`shared_preferences`) and be read at startup.

**Why it must never show in release:** it would let anyone point the real app at any server — a phishing or
data-leak tool shipped by me. It sits behind `kDebugMode`, a constant the compiler removes from release builds,
and the stored value is only read in debug.

## Level 4 — icon, splash, name

Own 1024×1024 icon (no alpha) and an adaptive foreground; splash and an Android 12 image (1152², the figure
inside the 768 circle) on `#3F51B5`. Display name `Users` in `AndroidManifest.xml` and `Info.plist`.
`INTERNET` is declared in the main manifest — it has been there since Practice 11. Without it the debug build
still works (the debug manifest adds it) and the release shows the Offline view forever.

## Level 5 — the release

Sizes (same commit):

| build | size |
|---|---|
| `flutter build apk --debug` (all ABIs, JIT, debug info) | 158.9 MB |
| `app-arm64-v8a-release.apk` (AOT, obfuscated, minified) | 18.1 MB |

`tool/release.sh` builds with `--split-per-abi --obfuscate --split-debug-info=build/symbols
--dart-define-from-file=env/prod.json` and archives `releases/<version>/` with the arm64 APK and `symbols/`
(gitignored — symbols belong to exactly one build).

**A crash log without symbols** has obfuscated names and no file:line, e.g. `#0 Kf.a (...)`,
`#1 Wd.b` — useless. **With them:**

```
flutter symbolize -i crash.txt -d releases/1.0.1+2/symbols/app.android-arm64.symbols
```

turns the frames back into `Geo.fromJson (package:week14/.../geo_model.dart:5)`.

`.aab`: `flutter build appbundle --release --dart-define-from-file=env/prod.json` built
`app-release.aab` (52.3 MB — every ABI inside). It cannot be
installed on a phone directly — it is a publishing format; Play builds per-device APKs from it.
