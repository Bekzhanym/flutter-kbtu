import 'package:kbtu_canteen/features/orders/models/order_model.dart';

abstract interface class OrderRepository {
  Future<List<Order>> getAll();

  Future<Order> getById(String id);

  Future<Order> create(Order draft);

  Future<Order> update(Order order);

  Future<void> delete(String id);
}
