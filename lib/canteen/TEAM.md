# Team

Solo project: there is no pair partner, so every area has one owner. The instructor confirms how the
pair rules (pull request reviews, a 35 % share of commits, the question on the partner's area) apply.

## Owners

| Folder | Owner | Reviewer |
|---|---|---|
| `lib/core/api`, `lib/core/json` | Bekzhan | — |
| `lib/core/storage`, `lib/core/env.dart`, `lib/core/get_it` | Bekzhan | — |
| `lib/core/widgets`, `lib/core/routes`, `lib/core/format`, `lib/core/launch` | Bekzhan | — |
| `lib/features/menu` | Bekzhan | — |
| `lib/features/orders` | Bekzhan | — |
| `lib/features/auth` | Bekzhan | — |
| `lib/features/settings`, `lib/features/profile`, `lib/features/about` | Bekzhan | — |
| release (`android/`, `ios/`, `env/`) | Bekzhan | — |

## Backend

- Catalogue: TheMealDB, `https://www.themealdb.com/api/json/v1/1` (no key).
- Collection: MockAPI.io, resource `orders`. The base URL goes in `.env` as `ORDERS_HOST` and `ORDERS_BASE_PATH`.

## Workflow

- Branches `feature/<name>`; every change reaches `main` through a pull request.
- Commit messages name the change, never `fix`, `wip` or `final`.

## Contributions

Paste `git shortlog -sn` here on the day of the defence.

## Decisions

See [docs/decisions.md](docs/decisions.md).
