# Users — Practice 13: Where Things Go

The users app from Practices 11–12 (JSONPlaceholder `/users`), reorganised so every file has a place,
every model has a seam to test through, and every rule has a test.

## Layout

```
lib/
  main.dart                         reads saved settings, builds the providers, runApp
  app.dart
  core/
    constants/  errors/  forms/  network/  platform/  storage/  widgets/
    get_it/injection_container.dart composition root: the only HttpUserRepository(
  features/
    users/      models/  providers/  repository/  screens/  widgets/
    auth/       providers/  screens/  widgets/
    settings/   providers/  screens/
    profile/    providers/  repository/  screens/  widgets/
test/            mirrors lib/
  fakes/        fake_user_repository.dart, user1_json.dart
tool/check_layers.sh
```

Dependencies point down: screens watch providers, providers use repositories, repositories touch the world.

## Run

```
flutter run
flutter test
./tool/check_layers.sh
```

Demo mode without network: set `const _useFakes = true;` in `lib/core/get_it/injection_container.dart`.

## Quality checklist

```
$ flutter analyze
Analyzing week13...                                             
No issues found! (ran in 2.6s)

$ dart format .
Formatted 59 files (0 changed) in 0.05 seconds.

$ flutter test
00:00 +39: All tests passed!

$ ./tool/check_layers.sh
(exit 0)
```
