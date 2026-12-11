import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/repository/fake_meal_repository.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/repository/fake_order_repository.dart';

void main() {
  late FakeOrderRepository orders;
  late FakeMealRepository meals;
  late OrdersProvider p;

  setUp(() {
    orders = FakeOrderRepository();
    meals = FakeMealRepository();
    p = OrdersProvider(orders, meals);
  });

  test('load fetches the orders and each distinct dish once', () async {
    await p.load();

    expect(p.lines, hasLength(3));
    expect(p.lines.every((l) => l.meal != null), isTrue);
    expect(meals.calls.where((c) => c.startsWith('id:')), hasLength(3));

    await p.load();
    expect(meals.calls.where((c) => c.startsWith('id:')), hasLength(3));
  });

  test('a dish that fails to load does not fail the orders', () async {
    meals.failWith = const NoConnectionException();

    await p.load();

    expect(p.error, isNull);
    expect(p.lines.first.meal, isNull);
  });

  test('an error keeps the last orders so the list stays visible', () async {
    await p.load();
    orders.failWith = const ServerException(503);

    await p.load();

    expect(p.error, isA<ServerException>());
    expect(p.lines, hasLength(3));
  });

  test('create, cancel and delete change the list and the counts', () async {
    await p.load();
    expect(p.activeCount, 2);

    final saved = await p.create(
      Order.draft(
        mealId: fakeMeals.last.id,
        quantity: 2,
        pickupAt: DateTime(2026, 12, 16, 12),
        createdAt: DateTime(2026, 12, 15, 10),
      ),
      fakeMeals.last,
    );
    expect(p.activeCount, 3);
    expect(p.lineById(saved.id)?.meal?.name, fakeMeals.last.name);

    await p.cancel(saved);
    expect(p.lineById(saved.id)?.order.status, OrderStatus.cancelled);
    expect(p.activeCount, 2);

    await p.delete(saved.id);
    expect(p.lineById(saved.id), isNull);
    expect(p.saving, isFalse);
  });

  test('a failed save leaves the list as it was and rethrows', () async {
    await p.load();
    orders.failWith = const ServerException(500);

    await expectLater(p.delete('1'), throwsA(isA<ServerException>()));
    expect(p.lineById('1'), isNotNull);
    expect(p.saving, isFalse);
  });
}
