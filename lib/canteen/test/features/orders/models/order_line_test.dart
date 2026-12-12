import 'dart:ui';

import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';
import 'package:kbtu_canteen/features/orders/repository/fake_order_repository.dart';

void main() {
  final mealsById = {for (final m in fakeMeals) m.id: m};

  test('join puts each order next to its dish and computes the total', () {
    final lines = OrderLine.join(fakeOrders, mealsById);
    final first = lines.first;

    expect(first.meal?.name, 'Chicken Handi');
    expect(first.total, first.meal!.price * first.order.quantity);
  });

  test('active orders come first, the soonest pickup on top', () {
    final lines = OrderLine.join(fakeOrders, mealsById);

    expect(lines.map((l) => l.order.id), ['1', '2', '3']);
    expect(lines.last.order.status, OrderStatus.collected);
  });

  test('a dish that could not be loaded leaves the line without a total', () {
    final lines = OrderLine.join(fakeOrders, const {});

    expect(lines.first.meal, isNull);
    expect(lines.first.total, isNull);
    expect(
      lines.first.title(lookupAppLocalizations(const Locale('en'))),
      'Dish #52795',
    );
  });

  test('activeTotal counts only placed and ready orders', () {
    final lines = OrderLine.join(fakeOrders, mealsById);

    expect(OrderLine.activeTotal(lines), 1600 * 2 + 1700);
  });
}
