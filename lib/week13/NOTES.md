# Practice 13 — Notes

## Level 1 — feature-first

The app already had `core/` and `features/` from Practice 11, so the moves were what was left over:
`users_cache` and `avatar_store` went into their feature's `repository/`, `core/utils/` was emptied
(`validators.dart` → `core/forms/`, `open_uri.dart` → `core/platform/`), `state_views.dart` was split into
one widget per file, every test moved to mirror `lib/`, and `dev/checks.dart` was deleted because the tests
do its job now. Every move is its own commit: `git log --oneline` reads as the story of the refactor.

The layer rule is `tool/check_layers.sh`. It prints nothing and exits 0 when the rule holds.

Broken on purpose: `import 'package:http/http.dart' as http;` added to `users_screen.dart`.
The app still compiled and ran. The script printed the file and exited 1:

```
lib/features/users/screens/users_screen.dart
```

The compiler has no opinion about layers. The script does.

## Level 2 — interfaces and fakes

`UserRepository` is an `abstract interface class`. `HttpUserRepository` talks to the server,
`FakeUserRepository({fail, delay})` returns two users built in Dart or throws `NoConnectionException`.
`UsersProvider`, `AuthProvider(SecureStore)` and `SettingsProvider(SharedPreferencesAsync)` get everything
that touches the disk or the wire through the constructor.

The composition root is `core/get_it/injection_container.dart` (our get_it container plays the role the
handout gives to `main.dart`). `grep -rn "HttpUserRepository(" lib/` shows the one call there, plus the
constructor's own declaration in `http_user_repository.dart`. Demo mode is `const _useFakes = true;` in the
same file: the app opens with two users, instantly, with no network.

**The arrange step against the old code:** in week 12 `UserRepository` was a concrete class that needed an
`ApiClient` with a `MockClient`, a `SecureStore` with mocked storage and a `UsersCache` with a temporary
directory, so the first line I could not write was simply
`final p = UsersProvider(FakeUserRepository(fail: true));` — there was no second implementation to pass in.

## Level 3 — tests

`flutter test` runs 39 tests in about two seconds, with no network. The `UsersProvider` tests use
`FakeUserRepository`; the `HttpUserRepository` tests use `MockClient` and a `UsersCache` whose directory
throws, so a test that touched the disk would fail.

Broken on purpose: `on ApiException catch (e) { error = e; }` → `catch (e) {}` in `UsersProvider.load`.

```
00:00 +1 -1: load NoConnection sets error [E]
  Expected: <Instance of 'NoConnectionException'>
    Actual: <null>
     Which: is not an instance of 'NoConnectionException'

  test/features/users/providers/users_provider_test.dart 24:7  main.<fn>.<fn>
```

Read top-down: which test (`load NoConnection sets error`), what it wanted, what it got, and the line of the
`expect`. Restored, green again.

## Level 4 — extracted widgets

`users_screen.dart` is now `UsersAppBar`, `UsersBody`, `CityFilterBar`, `EmptyUsersView` and
`UsersErrorView`. `UserDetailScreen` gave up `UserContactSection`, `LoginScreen` gave up `PasswordField`.
The longest `build()` in `lib/` is 52 lines.

**Why a widget and not a `_buildHeader()` method:** a widget can be `const` and skip rebuilding, has its own
`BuildContext` and rebuild scope, and shows up by name in DevTools and in `find.byType`.
A method is only a piece of the parent's `build`, rebuilt every time the parent is.

Broken on purpose: the Retry label changed to `Try again`.

```
Expected: exactly one matching candidate
  Actual: _TextWidgetFinder:<Found 0 widgets with text "Retry": []>
   Which: means none were found but one was expected
```

The screen changed and the test noticed. Changed back.

## Level 5 — reading a trace

Planted: `FakeUserRepository.getAll` parsed a copy of the real JSON of user 1 with
`"geo": {"lat": -37.3159, "lng": "81.1496"}` — `lat` a number instead of a string.

```
type 'double' is not a subtype of type 'String' in type cast                                  ← 1. the message
#0      new Geo.fromJson (package:week13/features/users/models/geo_model.dart:5:35)          ← 2. my first frame
#1      new Address.fromJson (package:week13/features/users/models/address_model.dart:24:14)
#2      new User.fromJson (package:week13/features/users/models/user_model.dart:36:24)
#3      FakeUserRepository.getAll (package:week13/features/users/repository/fake_user_repository.dart:70:34)
<asynchronous suspension>
#4      UsersProvider.load (package:week13/features/users/providers/users_provider.dart:31:22)  ← 3. the path
<asynchronous suspension>
```

1. **The message:** a `double` arrived where the code cast to `String`.
2. **First frame:** `geo_model.dart` line 5, column 35 — `json['lat'] as String` in `Geo.fromJson`.
3. **The path:** `Geo.fromJson` ← `Address.fromJson` ← `User.fromJson` ← `getAll` ← `UsersProvider.load`,
   with `<asynchronous suspension>` where an `await` crossed between frames.

**The data:** user 1 (Leanne Graham), field `address.geo.lat`, value `-37.3159` without quotes.

`#0` was the right place to throw, because the model is where the contract "lat is a string" is written,
and the wrong place to fix, because the model has no idea who to tell — the repository is the boundary with
the server, so it catches the `TypeError` and turns it into `BadResponseException('users: …')`, and the
screen shows the generic error instead of crashing.

Reproduced in `user_model_test.dart` (`Geo.fromJson` with a number `lat` → `TypeError`) and asserted at the
repository level in `http_user_repository_test.dart` (`getAll` → `BadResponseException` with detail starting
`users:`). The `TypeError` → `BadResponseException` mapping in `HttpUserRepository._parse` dates from
Practice 11, so the repository test was green as soon as it was written.

No `print` in `lib/`: `avoid_print` is on in `analysis_options.yaml`; the API client logs with
`log(..., name: 'api')` from `dart:developer`.
