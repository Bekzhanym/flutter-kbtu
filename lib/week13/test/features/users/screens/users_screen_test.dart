import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:shared_preferences_platform_interface/in_memory_shared_preferences_async.dart';
import 'package:shared_preferences_platform_interface/shared_preferences_async_platform_interface.dart';
import 'package:week13/features/settings/providers/settings_provider.dart';
import 'package:week13/features/users/providers/users_provider.dart';
import 'package:week13/features/users/screens/users_screen.dart';

import '../../../fakes/fake_user_repository.dart';

void main() {
  late SettingsProvider settings;

  setUp(() {
    SharedPreferencesAsyncPlatform.instance =
        InMemorySharedPreferencesAsync.empty();
    settings = SettingsProvider(SharedPreferencesAsync(), dark: false);
  });

  Widget app(UsersProvider model) => MaterialApp(
    home: MultiProvider(
      providers: [
        ChangeNotifierProvider.value(value: settings),
        ChangeNotifierProvider.value(value: model),
      ],
      child: const UsersScreen(),
    ),
  );

  testWidgets('shows the offline view and Retry', (tester) async {
    const delay = Duration(seconds: 1);
    final model = UsersProvider(FakeUserRepository(fail: true, delay: delay));
    await tester.pumpWidget(app(model));
    unawaited(model.load());
    await tester.pump(delay);

    expect(find.text('No connection'), findsOneWidget);
    expect(find.text('Retry'), findsOneWidget);

    await tester.tap(find.text('Retry'));
    await tester.pump();

    expect(find.byType(CircularProgressIndicator), findsOneWidget);

    await tester.pump(delay);
    expect(find.text('No connection'), findsOneWidget);
  });

  testWidgets('shows users and filters by city chip', (tester) async {
    final model = UsersProvider(FakeUserRepository());
    await model.load();
    await tester.pumpWidget(app(model));

    expect(find.text('Aigerim Sadykova'), findsOneWidget);
    expect(find.text('Daniyar Omarov'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Astana'));
    await tester.pump();

    expect(find.text('Aigerim Sadykova'), findsNothing);
    expect(find.text('Users · Astana'), findsOneWidget);
  });
}
