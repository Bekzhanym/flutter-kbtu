import 'package:get_it/get_it.dart';
import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/env.dart';
import 'package:kbtu_canteen/core/storage/secure_store.dart';
import 'package:kbtu_canteen/features/auth/providers/auth_provider.dart';
import 'package:kbtu_canteen/features/auth/repository/auth_repository.dart';
import 'package:kbtu_canteen/features/auth/repository/fake_auth_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/http_meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/menu_cache.dart';
import 'package:kbtu_canteen/features/orders/repository/fake_order_repository.dart';
import 'package:kbtu_canteen/features/orders/repository/http_order_repository.dart';
import 'package:kbtu_canteen/features/orders/repository/order_repository.dart';
import 'package:kbtu_canteen/features/profile/repository/local_profile_repository.dart';
import 'package:kbtu_canteen/features/profile/repository/profile_repository.dart';
import 'package:shared_preferences/shared_preferences.dart';

final getIt = GetIt.instance;

const _fakeDelay = Duration(milliseconds: 400);

bool get useFakeOrders => Env.useFakes || Env.ordersHost.isEmpty;

Future<void> init() async {
  getIt.registerLazySingleton<SharedPreferencesAsync>(
    SharedPreferencesAsync.new,
  );
  getIt.registerLazySingleton<SecureStore>(SecureStore.new);
  getIt.registerLazySingleton<Client>(Client.new, dispose: (c) => c.close());
  getIt.registerLazySingleton<MenuCache>(MenuCache.new);

  getIt.registerLazySingleton<AuthRepository>(
    () => FakeAuthRepository(delay: _fakeDelay),
  );
  final token = await getIt<SecureStore>().readToken();
  getIt.registerLazySingleton<AuthProvider>(
    () => AuthProvider(
      getIt<AuthRepository>(),
      getIt<SecureStore>(),
      token: token,
    ),
  );

  getIt.registerLazySingleton<ProfileRepository>(
    () => LocalProfileRepository(getIt<SharedPreferencesAsync>()),
  );

  getIt.registerLazySingleton<MealRepository>(
    () => Env.useFakes
        ? FakeMealRepository(delay: _fakeDelay)
        : HttpMealRepository(
            ApiClient(
              getIt<Client>(),
              host: Env.mealsHost,
              basePath: Env.mealsBasePath,
            ),
            getIt<MenuCache>(),
          ),
  );

  getIt.registerLazySingleton<OrderRepository>(
    () => useFakeOrders
        ? FakeOrderRepository(delay: _fakeDelay)
        : HttpOrderRepository(
            ApiClient(
              getIt<Client>(),
              host: Env.ordersHost,
              basePath: Env.ordersBasePath,
              store: getIt<SecureStore>(),
              onUnauthorized: () => getIt<AuthProvider>().expire(),
            ),
          ),
  );
}
