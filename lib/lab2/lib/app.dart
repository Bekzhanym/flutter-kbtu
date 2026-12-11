import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/features/about/screens/about_screen.dart';
import 'package:trip_planner/features/auth/screens/login_screen.dart';
import 'package:trip_planner/core/routes/app_routes.dart';
import 'package:trip_planner/features/countries/models/country_model.dart';
import 'package:trip_planner/features/countries/screens/country_detail_screen.dart';
import 'package:trip_planner/features/home/screens/home_shell.dart';
import 'package:trip_planner/features/settings/providers/settings_provider.dart';
import 'package:trip_planner/features/trips/models/trip_model.dart';
import 'package:trip_planner/features/trips/screens/trip_form_screen.dart';

class App extends StatelessWidget {
  const App({super.key, required this.initialRoute});

  final String initialRoute;

  static const _seed = Colors.teal;

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Trip Planner',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(colorSchemeSeed: _seed),
      darkTheme: ThemeData(colorSchemeSeed: _seed, brightness: Brightness.dark),
      themeMode: context.watch<SettingsProvider>().dark
          ? ThemeMode.dark
          : ThemeMode.light,
      initialRoute: initialRoute,
      onGenerateRoute: onGenerateRoute,
    );
  }

  static Route<Object?>? onGenerateRoute(RouteSettings s) =>
      switch ((s.name, s.arguments)) {
        (AppRoutes.login, _) => _page<void>(s, const LoginScreen()),
        (AppRoutes.home, _) => _page<void>(s, const HomeShell()),
        (AppRoutes.about, _) => _page<void>(s, const AboutScreen()),
        (AppRoutes.country, final Country c) => _page<void>(
          s,
          CountryDetailScreen(code: c.alpha3, preloaded: c),
        ),
        (AppRoutes.country, final String code) => _page<void>(
          s,
          CountryDetailScreen(code: code),
        ),
        (AppRoutes.tripForm, final Trip t) => _page<Trip>(
          s,
          TripFormScreen(
            initial: t,
            countryCode: t.countryCode,
            countryName: t.countryName,
          ),
        ),
        (AppRoutes.tripForm, final Country c) => _page<Trip>(
          s,
          TripFormScreen(countryCode: c.alpha3, countryName: c.name.common),
        ),
        _ => null,
      };

  static MaterialPageRoute<T> _page<T>(RouteSettings s, Widget page) =>
      MaterialPageRoute<T>(settings: s, builder: (_) => page);
}
