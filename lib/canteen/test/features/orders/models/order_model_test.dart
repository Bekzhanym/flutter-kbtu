import 'package:flutter_test/flutter_test.dart';
import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';

Map<String, dynamic> orderJson({String status = 'placed'}) => {
  'id': '7',
  'mealId': '52795',
  'quantity': 2,
  'pickupAt': '2026-12-15T07:30:00.000Z',
  'comment': null,
  'status': status,
  'createdAt': '2026-12-15T04:00:00.000Z',
};

void main() {
  test('fromJson reads every field; comment may be null', () {
    final o = Order.fromJson(orderJson());

    expect(o.id, '7');
    expect(o.quantity, 2);
    expect(o.status, OrderStatus.placed);
    expect(o.comment, isNull);
    expect(o.pickupAt.toUtc(), DateTime.utc(2026, 12, 15, 7, 30));
  });

  test('toJson round-trips and a draft sends no id', () {
    final o = Order.fromJson(orderJson());
    expect(Order.fromJson(o.toJson()), o);

    final draft = Order.draft(
      mealId: '1',
      quantity: 1,
      pickupAt: DateTime.utc(2026, 12, 15, 7),
      createdAt: DateTime.utc(2026, 12, 15, 6),
    );
    expect(draft.toJson().containsKey('id'), isFalse);
    expect(draft.toJson()['status'], 'placed');
  });

  test('an unknown status names the field', () {
    expect(
      () => Order.fromJson(orderJson(status: 'eaten')),
      throwsA(isA<JsonPathException>().having((e) => e.path, 'path', 'status')),
    );
  });

  test('copyWith can clear the comment', () {
    final o = Order.fromJson(orderJson()).copyWith(comment: () => 'hot');
    expect(o.comment, 'hot');
    expect(o.copyWith(comment: () => null).comment, isNull);
    expect(o.copyWith(quantity: 3).comment, 'hot');
  });
}
