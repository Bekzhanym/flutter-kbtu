import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/features/about/screens/about_screen.dart';
import 'package:kbtu_canteen/features/auth/providers/auth_provider.dart';
import 'package:kbtu_canteen/features/auth/screens/login_screen.dart';
import 'package:kbtu_canteen/features/auth/screens/onboarding_screen.dart';
import 'package:kbtu_canteen/features/home/screens/home_shell.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/screens/meal_detail_screen.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/screens/order_detail_screen.dart';
import 'package:kbtu_canteen/features/orders/screens/order_form_screen.dart';
import 'package:kbtu_canteen/features/profile/screens/profile_screen.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class App extends StatefulWidget {
  const App({super.key, required this.initialRoute});

  final String initialRoute;

  static Route<Object?>? onGenerateRoute(RouteSettings s) =>
      switch ((s.name, s.arguments)) {
        (AppRoutes.onboarding, _) => _page<void>(s, const OnboardingScreen()),
        (AppRoutes.login, _) => _page<void>(s, const LoginScreen()),
        (AppRoutes.home, _) => _page<void>(s, const HomeShell()),
        (AppRoutes.about, _) => _page<void>(s, const AboutScreen()),
        (AppRoutes.profile, _) => _page<void>(s, const ProfileScreen()),
        (AppRoutes.meal, final Meal m) => _page<void>(
          s,
          MealDetailScreen(id: m.id, preview: m),
        ),
        (AppRoutes.orderForm, final Meal m) => _page<Order>(
          s,
          OrderFormScreen(meal: m),
        ),
        (AppRoutes.orderForm, final OrderLine l) => _page<Order>(
          s,
          OrderFormScreen(meal: l.meal, initial: l.order),
        ),
        (AppRoutes.order, final String id) => _page<void>(
          s,
          OrderDetailScreen(id: id),
        ),
        _ => null,
      };

  static MaterialPageRoute<T> _page<T>(RouteSettings s, Widget page) =>
      MaterialPageRoute<T>(settings: s, builder: (_) => page);

  @override
  State<App> createState() => _AppState();
}

class _AppState extends State<App> {
  static const _seed = Colors.deepOrange;

  final _navigator = GlobalKey<NavigatorState>();
  late final AuthProvider _auth = context.read<AuthProvider>();
  late bool _signedIn = _auth.signedIn;

  @override
  void initState() {
    super.initState();
    _auth.addListener(_onAuthChanged);
  }

  void _onAuthChanged() {
    if (_auth.signedIn == _signedIn) return;
    _signedIn = _auth.signedIn;
    if (!_signedIn) context.read<OrdersProvider>().clear();
    _navigator.currentState?.pushNamedAndRemoveUntil(
      _signedIn ? AppRoutes.home : AppRoutes.login,
      (_) => false,
    );
  }

  @override
  void dispose() {
    _auth.removeListener(_onAuthChanged);
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      navigatorKey: _navigator,
      onGenerateTitle: (context) => context.l10n.appTitle,
      locale: context.select<SettingsProvider, Locale>(
        (s) => s.language.locale,
      ),
      supportedLocales: AppLocalizations.supportedLocales,
      localizationsDelegates: AppLocalizations.localizationsDelegates,
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: _seed),
      darkTheme: ThemeData(colorSchemeSeed: _seed, brightness: Brightness.dark),
      themeMode: context.select<SettingsProvider, bool>((s) => s.dark)
          ? ThemeMode.dark
          : ThemeMode.light,
      initialRoute: widget.initialRoute,
      onGenerateRoute: App.onGenerateRoute,
    );
  }
}
