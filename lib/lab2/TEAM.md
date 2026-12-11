# Team

Solo project: there is no pair partner, so every area has one owner. The instructor confirms how R2–R3
(pull request reviews, a 35 % share of commits) are applied to a solo Lab 2.

## Owners

| Folder | Owner | Reviewer |
|---|---|---|
| `lib/core/api`, `lib/core/json` | Bekzhan | — |
| `lib/core/storage`, `lib/core/env.dart` | Bekzhan | — |
| `lib/core/widgets`, `lib/core/routes`, `lib/core/format`, `lib/core/launch` | Bekzhan | — |
| `lib/features/countries` | Bekzhan | — |
| `lib/features/trips` | Bekzhan | — |
| `lib/features/auth` | Bekzhan | — |
| `lib/features/settings`, `lib/features/profile`, `lib/features/about` | Bekzhan | — |
| `lib/features/home` | Bekzhan | — |
| `test/` | Bekzhan | — |
| release (`android/`, `ios/`, `env/`) | Bekzhan | — |

## Backend

- Catalogue: REST Countries v5, `https://api.restcountries.com/countries/v5` (the key is in `.env`).
- Collection: MockAPI.io, resource `trips`. The base URL goes in `.env` as `TRIPS_HOST` and `TRIPS_BASE_PATH`.

## Workflow

- Branches are named `feature/<name>`. Every change reaches `main` through a pull request.
- Commit messages name the change (`add offline cache for countries`), never `fix`, `wip` or `final`.

## Contributions

Paste `git shortlog -sn` here on the day of the defence.

## Decisions

See the **Decisions** section of [README.md](README.md). Each line has its owner.
