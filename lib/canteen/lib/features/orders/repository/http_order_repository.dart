import 'dart:developer';

import 'package:kbtu_canteen/core/api/api_client.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/json/json_path_exception.dart';
import 'package:kbtu_canteen/core/json/json_read.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/repository/order_repository.dart';

class HttpOrderRepository implements OrderRepository {
  HttpOrderRepository(this._api);

  final ApiClient _api;

  static const _path = '/orders';

  @override
  Future<List<Order>> getAll() async {
    final json = await _api.get(_path);
    return _parse('orders', () {
      if (json is! List) {
        throw JsonPathException('', 'expected a list, got ${json.runtimeType}');
      }
      return [
        for (var i = 0; i < json.length; i++)
          _item(i, () => Order.fromJson(asObject(json[i]))),
      ];
    });
  }

  @override
  Future<Order> getById(String id) async {
    final json = await _api.get('$_path/$id');
    return _parse('orders/$id', () => Order.fromJson(asObject(json)));
  }

  @override
  Future<Order> create(Order draft) async {
    final json = await _api.post(_path, draft.toJson());
    return _parse('orders (POST)', () => Order.fromJson(asObject(json)));
  }

  @override
  Future<Order> update(Order order) async {
    final json = await _api.put('$_path/${order.id}', order.toJson());
    return _parse(
      'orders/${order.id} (PUT)',
      () => Order.fromJson(asObject(json)),
    );
  }

  @override
  Future<void> delete(String id) => _api.delete('$_path/$id');

  Order _item(int i, Order Function() read) {
    try {
      return read();
    } on JsonPathException catch (e) {
      throw e.under('[$i]');
    }
  }

  T _parse<T>(String resource, T Function() parse) {
    try {
      return parse();
    } on JsonPathException catch (e) {
      log('$resource: $e', name: 'api');
      throw BadResponseException('$resource: $e');
    }
  }
}
