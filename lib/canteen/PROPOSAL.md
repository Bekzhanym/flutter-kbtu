# KBTU Canteen — proposal

## The user and the sentence

A KBTU student browses today's canteen menu between classes, orders a dish for a pickup time and
collects it without standing in the queue.

## Features

| Feature | Folder | What it does | Owner |
|---|---|---|---|
| menu | `lib/features/menu` | categories, search-as-you-type, dish detail; works offline from a file cache | Bekzhan |
| orders | `lib/features/orders` | create, list, edit, cancel, delete pickup orders; each order shows its dish (join) | Bekzhan |
| auth | `lib/features/auth` | login, token in secure storage, sign out, 401 → login | Bekzhan |
| profile & settings | `lib/features/settings`, `lib/features/profile`, `lib/features/about` | dark mode, last category, student photo, about | Bekzhan |

## Screens

| # | Screen | Shows | States |
|---|---|---|---|
| 1 | Onboarding | three cards: what the app does, how pickup works, sign in | — |
| 2 | Login | email + password form, validation beside the field | idle · in flight · error |
| 3 | Menu | category chips + search field (debounced) + dish list; ≥ 600 px → grid | loading · error · empty · data (+ stale banner) |
| 4 | Dish detail | photo, category, area, ingredients, price, "Order" button; ≥ 600 px → two columns | loading · error · data |
| 5 | Order form | dish, quantity, pickup time, comment; validators; create and edit | idle · saving · error |
| 6 | My orders | orders joined with their dish (name, photo, price × qty), status chips, total | loading · error · empty · data |
| 7 | Order detail | dish + order, edit, cancel, delete (both ask), share as text | loading · error · data |
| 8 | Settings | dark mode, student photo, sign out | — |
| 9 | About | version, mode (fakes/real), environment, hosts | — |

## Data

- **Catalogue (public API):** TheMealDB, `https://www.themealdb.com/api/json/v1/1`.
  - `categories.php` → categories; `filter.php?c=` → dishes of a category;
    `search.php?s=` → search-as-you-type (F4); `lookup.php?i=` → one dish.
- **Collection (CRUD):** MockAPI.io, resource `orders`.
- **Models:**
  - `Meal(id, name, category, area?, thumb, instructions?, ingredients: List<Ingredient>)` —
    `area` and `instructions` are nullable (`filter.php` returns only id, name, thumb);
    ingredients are flattened from `strIngredient1..20` / `strMeasure1..20`.
  - `Order(id, mealId, quantity, pickupAt, comment?, status, createdAt)` —
    `status` is an enum (`placed`, `ready`, `collected`, `cancelled`); `comment` is nullable.
  - Join (F5): `OrderLine(order, meal?)` — built in the model from orders + meals; total = price × quantity.
- **Price:** TheMealDB has no prices, so the canteen price is derived from the dish id in the model
  (deterministic, tested).

## Storage and device

| What | Where | Why |
|---|---|---|
| auth token | secure storage | a secret |
| dark mode, onboarding seen, last category | shared preferences | small settings |
| menu (categories + last dish lists) | file in the documents directory | offline catalogue with a stale banner |
| student photo | file + path in preferences | survives a restart |
| **device feature** | camera (image_picker) | photo for the student card in Settings |

## Split

Solo: every feature, `core/` and the release are owned by Bekzhan. The demo goes
login → menu → search → dish detail → order → my orders → edit / cancel → offline banner → settings → about.

## Risks

1. **TheMealDB is down or slow in the exam room** → the app runs with `--dart-define=USE_FAKES=true`;
   the fakes are deterministic and cover every screen; the menu also works from the file cache.
2. **MockAPI free tier limits (resources / records)** → one resource `orders` only; if the limit is hit,
   a local Mockoon with the same routes, switched by `ORDERS_HOST` in the env file.

## Scope changes

None yet.
