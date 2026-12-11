import 'package:flutter/material.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:provider/provider.dart';
import 'package:trip_planner/app.dart';
import 'package:trip_planner/core/routes/app_routes.dart';
import 'package:trip_planner/core/storage/secure_store.dart';
import 'package:trip_planner/features/auth/providers/auth_provider.dart';
import 'package:trip_planner/features/auth/repository/fake_auth_repository.dart';
import 'package:trip_planner/features/auth/screens/login_screen.dart';

Future<FakeAuthRepository> _pump(WidgetTester tester) async {
  FlutterSecureStorage.setMockInitialValues({});
  final repo = FakeAuthRepository(delay: const Duration(milliseconds: 50));
  await tester.pumpWidget(
    ChangeNotifierProvider(
      create: (_) => AuthProvider(repo, SecureStore()),
      child: MaterialApp(
        initialRoute: AppRoutes.login,
        routes: {
          AppRoutes.login: (_) => const LoginScreen(),
          AppRoutes.home: (_) => const Scaffold(body: Text('HOME')),
        },
      ),
    ),
  );
  return repo;
}

Future<void> _fill(WidgetTester tester, String email, String password) async {
  await tester.enterText(find.widgetWithText(TextFormField, 'Email'), email);
  await tester.enterText(
    find.widgetWithText(TextFormField, 'Password'),
    password,
  );
  await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
}

void main() {
  testWidgets('started on login: nothing underneath, no back button', (
    tester,
  ) async {
    FlutterSecureStorage.setMockInitialValues({});
    await tester.pumpWidget(
      ChangeNotifierProvider(
        create: (_) => AuthProvider(FakeAuthRepository(), SecureStore()),
        child: const MaterialApp(
          initialRoute: AppRoutes.login,
          onGenerateRoute: App.onGenerateRoute,
        ),
      ),
    );
    await tester.pump(const Duration(milliseconds: 500));

    expect(find.byType(LoginScreen), findsOneWidget);
    expect(find.byType(BackButton), findsNothing);
    final nav = tester.state<NavigatorState>(find.byType(Navigator));
    expect(nav.canPop(), isFalse);
  });

  testWidgets('empty fields are explained and nothing is sent', (
    tester,
  ) async {
    final repo = await _pump(tester);
    await tester.tap(find.widgetWithText(FilledButton, 'Sign in'));
    await tester.pumpAndSettle();
    expect(find.text('Enter your email'), findsOneWidget);
    expect(find.text('Enter your password'), findsOneWidget);
    expect(repo.calls, 0);
  });

  testWidgets('a wrong password shows the server error, stays here', (
    tester,
  ) async {
    await _pump(tester);
    await _fill(tester, 'a@b.kz', 'short');
    await tester.pump();
    expect(find.byType(CircularProgressIndicator), findsOneWidget);
    await tester.pumpAndSettle();
    expect(find.text('Wrong email or password.'), findsOneWidget);
    expect(find.text('HOME'), findsNothing);
  });

  testWidgets('a good login opens the catalogue', (tester) async {
    await _pump(tester);
    await _fill(tester, 'a@b.kz', '12345678');
    await tester.pumpAndSettle();
    expect(find.text('HOME'), findsOneWidget);
  });
}
