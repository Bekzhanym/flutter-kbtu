# Trip Planner

A travel planner. The **catalogue** of 250 countries comes from the public
[REST Countries v5](https://restcountries.com) API: search, region filter, paging, a detail page with links.
The **collection** is the user's own trips, with full create / read / update / delete:
country, dates, budget, notes and rating. The app survives a restart, the metro and a user who says No.

| Catalogue | Country |
|---|---|
| ![catalogue](docs/screenshot_catalogue.png) | ![country](docs/screenshot_country.png) |

## Run

```bash
flutter pub get
flutter run --dart-define-from-file=.env
flutter run --dart-define=USE_FAKES=true
flutter run --release --dart-define-from-file=env/prod.json --dart-define-from-file=.env
```

`.env` is gitignored and holds the REST Countries key:

```
ENV=dev
COUNTRIES_API_KEY=rc_live_…
TRIPS_HOST=xxxx.mockapi.io
TRIPS_BASE_PATH=/api/v1
```

`USE_FAKES=true` runs the whole app on the `Fake…` repositories, with no network.
Trips also stay on the fake while `TRIPS_HOST` is empty. In VS Code, use the launch configurations
**Lab 2** and **Lab 2 (fakes, offline)**.

## Architecture in five lines

1. `lib/core/` holds what everyone shares: `api/` (`ApiClient`, sealed `ApiException`), `json/`, `storage/`, `widgets/`, `routes/`, and `env.dart`.
2. `lib/features/<name>/` holds one feature: `models/`, `repository/` (an interface plus `Http…` and `Fake…`), `providers/` (a `ChangeNotifier`), `screens/` and `widgets/`.
3. Screen → Provider → Repository → ApiClient → `http.Client`. Each layer knows only the one below it.
4. `main.dart` is the only composition root: get_it registrations, values read before `runApp`, and the choice of `Fake` or `Http`.
5. `tool/check_layers.sh` prints nothing while the layers are clean.

## Quality

```
$ flutter analyze
No issues found!
$ dart format --output=none --set-exit-if-changed .
Formatted 99 files (0 changed)
$ flutter test
00:03 +103: All tests passed!
$ ./tool/check_layers.sh
(no output)
```

**103 tests** in 20 files, offline, in about 3 seconds. They cover the models (valid JSON, wrong types,
round-trips), the repositories (MockClient for 404, 500 and SocketException), every ChangeNotifier
(data and NoConnection), and widget tests for both lists, the detail page, the form and login.

## Team

| Area | Owner | Reviewer |
|---|---|---|
| everything (solo) | Bekzhan | — |

See [TEAM.md](TEAM.md).

## Decisions

- Countries come from REST Countries **v5**, because v3.1 from the handout was shut down; the key goes in `?api-key=`, since the `Authorization` header belongs to our own token. — Bekzhan
- Search uses the `names.common=` filter, not `q=`, because `q` also matches borders ("kaz" returned China and Russia). — Bekzhan
- `utf8.decode(bodyBytes)` instead of `response.body`: without a charset header the body would be read as latin1, and ₸ and the flag emoji would break. — Bekzhan
- `fromJson` reads through the `JsonRead` helpers, so a wrong type names its path (`countries: data.objects[0].population`) and never uses `!`. — Bekzhan
- `CountriesProvider` numbers its requests, so a slow old search cannot overwrite a newer one. — Bekzhan
- A swipe never removes a trip by itself; the row disappears only when the server says yes. — Bekzhan
- Trip dates are calendar days: the server time is cut off, and day differences are computed in UTC, so daylight saving cannot shift a trip. — Bekzhan
- The token lives only in `flutter_secure_storage`. The countries client is built without the store, so the token never leaves for a third-party host. — Bekzhan
- The first page of the catalogue is cached in Documents. Offline, it comes back with a banner, and with no cache the honest Offline view appears. — Bekzhan
- The default region and dark mode are read in `main()` before `runApp`, so the first frame is already right. — Bekzhan
