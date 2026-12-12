import 'package:flutter/material.dart';
import 'package:kbtu_canteen/app.dart';
import 'package:kbtu_canteen/core/get_it/injection_container.dart' as di;
import 'package:kbtu_canteen/core/l10n/app_language.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/storage/storage_keys.dart';
import 'package:kbtu_canteen/features/auth/providers/auth_provider.dart';
import 'package:kbtu_canteen/features/menu/providers/menu_provider.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/repository/order_repository.dart';
import 'package:kbtu_canteen/features/profile/providers/profile_provider.dart';
import 'package:kbtu_canteen/features/profile/repository/profile_repository.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await di.init();
  final getIt = di.getIt;

  final prefs = getIt<SharedPreferencesAsync>();
  final dark = await prefs.getBool(StorageKeys.darkMode) ?? false;
  final language = AppLanguage.fromCode(
    await prefs.getString(StorageKeys.language),
  );
  final lastCategory = await prefs.getString(StorageKeys.lastCategory);
  final seen = await prefs.getBool(StorageKeys.onboardingSeen) ?? false;
  final auth = getIt<AuthProvider>();

  runApp(
    MultiProvider(
      providers: [
        Provider<MealRepository>.value(value: getIt<MealRepository>()),
        ChangeNotifierProvider.value(value: auth),
        ChangeNotifierProvider(
          create: (_) => SettingsProvider(
            prefs,
            dark: dark,
            lastCategory: lastCategory,
            language: language,
          ),
        ),
        ChangeNotifierProvider(
          create: (_) => ProfileProvider(getIt<ProfileRepository>())..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => MenuProvider(
            getIt<MealRepository>(),
            category: lastCategory,
          )..load(),
        ),
        ChangeNotifierProvider(
          create: (_) => OrdersProvider(
            getIt<OrderRepository>(),
            getIt<MealRepository>(),
          ),
        ),
      ],
      child: App(
        initialRoute: !seen
            ? AppRoutes.onboarding
            : auth.signedIn
            ? AppRoutes.home
            : AppRoutes.login,
      ),
    ),
  );
}
