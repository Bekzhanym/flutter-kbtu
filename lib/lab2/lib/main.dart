import 'package:flutter/material.dart';
import 'package:get_it/get_it.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:trip_planner/app.dart';
import 'package:trip_planner/core/api/api_client.dart';
import 'package:trip_planner/core/env.dart';
import 'package:trip_planner/core/routes/app_routes.dart';
import 'package:trip_planner/core/storage/secure_store.dart';
import 'package:trip_planner/core/storage/storage_keys.dart';
import 'package:trip_planner/features/auth/providers/auth_provider.dart';
import 'package:trip_planner/features/auth/repository/auth_repository.dart';
import 'package:trip_planner/features/auth/repository/fake_auth_repository.dart';
import 'package:trip_planner/features/countries/models/country_region.dart';
import 'package:trip_planner/features/countries/providers/countries_provider.dart';
import 'package:trip_planner/features/countries/repository/countries_cache.dart';
import 'package:trip_planner/features/countries/repository/country_repository.dart';
import 'package:trip_planner/features/countries/repository/fake_country_repository.dart';
import 'package:trip_planner/features/countries/repository/http_country_repository.dart';
import 'package:trip_planner/features/profile/providers/profile_provider.dart';
import 'package:trip_planner/features/profile/repository/avatar_store.dart';
import 'package:trip_planner/features/settings/providers/settings_provider.dart';
import 'package:trip_planner/features/trips/providers/trips_provider.dart';
import 'package:trip_planner/features/trips/repository/fake_trip_repository.dart';
import 'package:trip_planner/features/trips/repository/http_trip_repository.dart';
import 'package:trip_planner/features/trips/repository/trip_repository.dart';

final getIt = GetIt.instance;

const _fakeDelay = Duration(milliseconds: 400);

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  _register();

  final prefs = getIt<SharedPreferencesAsync>();
  final dark = await prefs.getBool(StorageKeys.darkMode) ?? false;
  final region = CountryRegion.fromName(
    await prefs.getString(StorageKeys.defaultRegion),
  );
  final token = await getIt<SecureStore>().readToken();
  final avatar = await getIt<AvatarStore>().load();

  runApp(
    MultiProvider(
      providers: [
        Provider<CountryRepository>.value(value: getIt<CountryRepository>()),
        ChangeNotifierProvider(
          create: (_) => AuthProvider(
            getIt<AuthRepository>(),
            getIt<SecureStore>(),
            token: token,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(prefs, dark: dark, region: region),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              ProfileProvider(getIt<AvatarStore>(), avatarPath: avatar),
        ),
        ChangeNotifierProvider(
          create: (_) =>
              CountriesProvider(getIt<CountryRepository>(), region: region)
                ..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => TripsProvider(getIt<TripRepository>())..load(),
        ),
      ],
      child: App(
        initialRoute: token == null ? AppRoutes.login : AppRoutes.home,
      ),
    ),
  );
}

void _register() {
  getIt.registerLazySingleton<SharedPreferencesAsync>(
    SharedPreferencesAsync.new,
  );
  getIt.registerLazySingleton<SecureStore>(SecureStore.new);
  getIt.registerLazySingleton<AvatarStore>(
    () => AvatarStore(getIt<SharedPreferencesAsync>()),
  );
  getIt.registerLazySingleton<Client>(Client.new, dispose: (c) => c.close());

  getIt.registerLazySingleton<AuthRepository>(
    () => FakeAuthRepository(delay: _fakeDelay),
  );

  getIt.registerLazySingleton<CountryRepository>(
    () => Env.useFakes
        ? FakeCountryRepository(delay: _fakeDelay)
        : HttpCountryRepository(
            ApiClient(
              getIt<Client>(),
              host: Env.countriesHost,
              basePath: '/countries/v5',
              fixedQuery: {'api-key': Env.countriesApiKey},
            ),
            CountriesCache(),
          ),
  );

  getIt.registerLazySingleton<TripRepository>(
    () => Env.useFakes || Env.tripsHost.isEmpty
        ? FakeTripRepository(delay: _fakeDelay)
        : HttpTripRepository(
            ApiClient(
              getIt<Client>(),
              host: Env.tripsHost,
              basePath: Env.tripsBasePath,
              store: getIt<SecureStore>(),
            ),
          ),
  );
}
