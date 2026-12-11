import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:http/http.dart' as http;
import 'package:http/testing.dart';
import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/repository/http_order_repository.dart';

import '../models/order_model_test.dart' show orderJson;

void main() {
  late http.Request sent;

  HttpOrderRepository repo(int status, Object? body) => HttpOrderRepository(
    ApiClient(
      MockClient((r) async {
        sent = r;
        return http.Response.bytes(utf8.encode(jsonEncode(body)), status);
      }),
      host: 'x.mockapi.io',
      basePath: '/api/v1',
    ),
  );

  test('getAll reads a list from /orders', () async {
    final list = await repo(200, [orderJson()]).getAll();

    expect(sent.url.path, '/api/v1/orders');
    expect(list.single.id, '7');
  });

  test('a broken item names its index and field', () async {
    final bad = orderJson()..remove('mealId');

    expect(
      repo(200, [orderJson(), bad]).getAll(),
      throwsA(
        isA<BadResponseException>().having(
          (e) => e.detail,
          'detail',
          contains('[1].mealId'),
        ),
      ),
    );
  });

  test('create POSTs the draft without an id', () async {
    final draft = Order.fromJson(orderJson());
    final saved = await repo(201, orderJson()).create(
      Order.draft(
        mealId: draft.mealId,
        quantity: draft.quantity,
        pickupAt: draft.pickupAt,
        createdAt: draft.createdAt,
      ),
    );

    expect(sent.method, 'POST');
    expect((jsonDecode(sent.body) as Map).containsKey('id'), isFalse);
    expect(saved.id, '7');
  });

  test('update PUTs to /orders/<id>; 404 is NotFoundException', () async {
    final order = Order.fromJson(orderJson());
    await repo(200, orderJson()).update(order);
    expect(sent.method, 'PUT');
    expect(sent.url.path, '/api/v1/orders/7');

    expect(
      repo(404, 'Not found').update(order),
      throwsA(isA<NotFoundException>()),
    );
  });
}
