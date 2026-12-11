import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';
import 'package:kbtu_canteen/features/orders/repository/order_repository.dart';

class FakeOrderRepository implements OrderRepository {
  FakeOrderRepository({
    this.delay = Duration.zero,
    this.failWith,
    List<Order>? seed,
  }) : _orders = [...(seed ?? fakeOrders)];

  final Duration delay;
  ApiException? failWith;
  final List<Order> _orders;
  int _nextId = 100;
  final List<String> calls = [];

  @override
  Future<List<Order>> getAll() async {
    await _tick('getAll');
    return List.unmodifiable(_orders);
  }

  @override
  Future<Order> getById(String id) async {
    await _tick('getById:$id');
    return _orders.firstWhere(
      (o) => o.id == id,
      orElse: () => throw const NotFoundException(),
    );
  }

  @override
  Future<Order> create(Order draft) async {
    await _tick('create');
    final saved = Order(
      id: '${_nextId++}',
      mealId: draft.mealId,
      quantity: draft.quantity,
      pickupAt: draft.pickupAt,
      comment: draft.comment,
      status: draft.status,
      createdAt: draft.createdAt,
    );
    _orders.add(saved);
    return saved;
  }

  @override
  Future<Order> update(Order order) async {
    await _tick('update:${order.id}');
    final i = _orders.indexWhere((o) => o.id == order.id);
    if (i < 0) throw const NotFoundException();
    _orders[i] = order;
    return order;
  }

  @override
  Future<void> delete(String id) async {
    await _tick('delete:$id');
    final before = _orders.length;
    _orders.removeWhere((o) => o.id == id);
    if (_orders.length == before) throw const NotFoundException();
  }

  Future<void> _tick(String call) async {
    calls.add(call);
    if (delay > Duration.zero) await Future<void>.delayed(delay);
    if (failWith case final e?) throw e;
  }
}

final fakeOrders = [
  Order(
    id: '1',
    mealId: '52795',
    quantity: 2,
    pickupAt: DateTime(2026, 12, 15, 12, 30),
    status: OrderStatus.placed,
    createdAt: DateTime(2026, 12, 15, 9, 5),
    comment: 'Less spicy, please',
  ),
  Order(
    id: '2',
    mealId: '53138',
    quantity: 1,
    pickupAt: DateTime(2026, 12, 15, 13, 10),
    status: OrderStatus.ready,
    createdAt: DateTime(2026, 12, 15, 9, 40),
  ),
  Order(
    id: '3',
    mealId: '53158',
    quantity: 1,
    pickupAt: DateTime(2026, 12, 12, 11, 0),
    status: OrderStatus.collected,
    createdAt: DateTime(2026, 12, 12, 8, 30),
  ),
];
