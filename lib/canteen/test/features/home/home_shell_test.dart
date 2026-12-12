import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/features/home/widgets/app_bottom_nav.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_tile.dart';

import '../../helpers/test_deps.dart';

void main() {
  Finder tab(String label) => find.descendant(
    of: find.byType(AppBottomNav),
    matching: find.text(label),
  );

  testWidgets('tapping a tab switches the screen', (tester) async {
    useSize(tester, const Size(390, 844));
    await tester.pumpWidget(TestDeps().app(AppRoutes.home));
    await tester.pumpAndSettle();
    expect(find.text('KBTU Canteen'), findsOneWidget);

    await tester.tap(tab('Settings'));
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsOneWidget);

    await tester.tap(tab('My orders'));
    await tester.pumpAndSettle();
    expect(find.text('Dark mode'), findsNothing);
  });

  testWidgets('the last dish scrolls clear of the bar', (tester) async {
    useSize(tester, const Size(390, 400));
    await tester.pumpWidget(TestDeps().app(AppRoutes.home));
    await tester.pumpAndSettle();

    await tester.drag(find.byType(MealTile).first, const Offset(0, -5000));
    await tester.pumpAndSettle();

    expect(
      tester.getBottomLeft(find.byType(MealTile).last).dy,
      lessThanOrEqualTo(tester.getTopLeft(tab('Menu')).dy),
    );
  });

  testWidgets('large text does not overflow the bar', (tester) async {
    useSize(tester, const Size(390, 844));
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    await tester.pumpWidget(TestDeps().app(AppRoutes.home));
    await tester.pumpAndSettle();
    expect(tester.takeException(), isNull);
  });

  testWidgets('wide screens use the rail', (tester) async {
    useSize(tester, const Size(900, 700));
    await tester.pumpWidget(TestDeps().app(AppRoutes.home));
    await tester.pumpAndSettle();
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.byType(AppBottomNav), findsNothing);
  });
}
