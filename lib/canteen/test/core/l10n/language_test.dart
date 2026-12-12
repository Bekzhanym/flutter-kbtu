import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/l10n/app_language.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/storage/storage_keys.dart';

import '../../helpers/test_deps.dart';

void main() {
  test('Kazakh is the default for an empty or unknown code', () {
    expect(AppLanguage.fromCode(null), AppLanguage.kk);
    expect(AppLanguage.fromCode('fr'), AppLanguage.kk);
    expect(AppLanguage.fromCode('en'), AppLanguage.en);
  });

  test('both dictionaries have the same keys', () {
    Set<String> keys(String code) {
      final file = File('lib/core/l10n/arb/app_$code.arb');
      final json = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
      return json.keys.where((k) => !k.startsWith('@')).toSet();
    }

    expect(keys('kk'), keys('en'));
  });

  testWidgets('settings switch the whole app and remember the choice', (
    tester,
  ) async {
    useSize(tester, const Size(390, 1000));
    final deps = TestDeps(language: AppLanguage.kk);
    await tester.pumpWidget(deps.app(AppRoutes.home));
    await tester.pumpAndSettle();
    expect(find.text('ҚБТУ асханасы'), findsOneWidget);
    expect(find.text('Тауық еті'), findsOneWidget);

    await tester.tap(find.text('Баптаулар'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();

    expect(find.text('Dark mode'), findsOneWidget);
    expect(find.text('My orders'), findsOneWidget);
    expect(await deps.prefs.getString(StorageKeys.language), 'en');
  });

  testWidgets('the language can be changed before signing in', (tester) async {
    final deps = TestDeps(language: AppLanguage.kk, token: null);
    await tester.pumpWidget(deps.app(AppRoutes.login));
    await tester.pumpAndSettle();
    expect(find.text('Құпиясөз'), findsOneWidget);

    await tester.tap(find.text('English'));
    await tester.pumpAndSettle();
    expect(find.text('Password'), findsOneWidget);
  });
}
