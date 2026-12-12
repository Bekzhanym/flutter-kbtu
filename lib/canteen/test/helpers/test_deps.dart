import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/app.dart';
import 'package:kbtu_canteen/core/l10n/app_language.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/core/storage/secure_store.dart';
import 'package:kbtu_canteen/features/auth/providers/auth_provider.dart';
import 'package:kbtu_canteen/features/auth/repository/fake_auth_repository.dart';
import 'package:kbtu_canteen/features/menu/providers/menu_provider.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/repository/fake_order_repository.dart';
import 'package:kbtu_canteen/features/profile/providers/profile_provider.dart';
import 'package:kbtu_canteen/features/profile/repository/fake_profile_repository.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';

class TestDeps {
  TestDeps({
    FakeMealRepository? meals,
    FakeOrderRepository? orders,
    FakeAuthRepository? authRepo,
    String? token = 'tok_student',
    this.language = AppLanguage.en,
  }) : meals = meals ?? FakeMealRepository(),
       orders = orders ?? FakeOrderRepository(),
       authRepo = authRepo ?? FakeAuthRepository() {
    FlutterSecureStorage.setMockInitialValues({});
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    auth = AuthProvider(this.authRepo, SecureStore(), token: token);
  }

  final AppLanguage language;
  final FakeMealRepository meals;
  final FakeOrderRepository orders;
  final FakeAuthRepository authRepo;
  final profiles = FakeProfileRepository();
  late final AuthProvider auth;
  late final prefs = SharedPreferencesAsync();

  Widget providers(Widget child) => MultiProvider(
    providers: [
      Provider<MealRepository>.value(value: meals),
      ChangeNotifierProvider.value(value: auth),
      ChangeNotifierProvider(
        create: (_) => SettingsProvider(prefs, dark: false, language: language),
      ),
      ChangeNotifierProvider(create: (_) => ProfileProvider(profiles)),
      ChangeNotifierProvider(
        create: (_) =>
            MenuProvider(meals, debounce: const Duration(milliseconds: 10))
              ..load(),
      ),
      ChangeNotifierProvider(create: (_) => OrdersProvider(orders, meals)),
    ],
    child: child,
  );

  Widget screen(Widget home) => providers(
    MaterialApp(
      home: home,
      onGenerateRoute: App.onGenerateRoute,
      locale: language.locale,
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
    ),
  );

  Widget app(String initialRoute) => providers(App(initialRoute: initialRoute));
}

void useSize(WidgetTester tester, Size size) {
  tester.view.physicalSize = size;
  tester.view.devicePixelRatio = 1;
  addTearDown(tester.view.reset);
}
