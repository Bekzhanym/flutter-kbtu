import 'package:flutter/foundation.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';
import 'package:kbtu_canteen/features/orders/repository/order_repository.dart';

class OrdersProvider extends ChangeNotifier {
  OrdersProvider(this._orders, this._meals);

  final OrderRepository _orders;
  final MealRepository _meals;

  List<Order> _items = const [];
  final Map<String, Meal> _mealsById = {};
  ApiException? error;
  bool loading = false;
  bool saving = false;

  bool _disposed = false;

  List<OrderLine> get lines => OrderLine.join(_items, _mealsById);

  int get activeCount => _items.where((o) => o.status.isActive).length;

  int get activeTotal => OrderLine.activeTotal(lines);

  OrderLine? lineById(String id) {
    for (final o in _items) {
      if (o.id == id) return OrderLine(o, _mealsById[o.mealId]);
    }
    return null;
  }

  Future<void> load() async {
    loading = true;
    error = null;
    _notify();
    try {
      _items = await _orders.getAll();
      await _fetchMissingMeals();
    } on ApiException catch (e) {
      error = e;
    } finally {
      loading = false;
      _notify();
    }
  }

  Future<Order> create(Order draft, Meal meal) => _save(() async {
    final saved = await _orders.create(draft);
    _mealsById[meal.id] = meal;
    _items = [..._items, saved];
    return saved;
  });

  Future<Order> update(Order order) => _save(() async {
    final saved = await _orders.update(order);
    _items = [for (final o in _items) o.id == saved.id ? saved : o];
    return saved;
  });

  Future<Order> cancel(Order order) =>
      update(order.copyWith(status: OrderStatus.cancelled));

  Future<void> delete(String id) => _save(() async {
    await _orders.delete(id);
    _items = [
      for (final o in _items)
        if (o.id != id) o,
    ];
  });

  void clear() {
    _items = const [];
    error = null;
    _notify();
  }

  Future<void> _fetchMissingMeals() async {
    final missing = {
      for (final o in _items)
        if (!_mealsById.containsKey(o.mealId)) o.mealId,
    };
    final found = await Future.wait(missing.map(_mealOrNull));
    for (final meal in found) {
      if (meal != null) _mealsById[meal.id] = meal;
    }
  }

  Future<Meal?> _mealOrNull(String id) async {
    try {
      return await _meals.byId(id);
    } on ApiException {
      return null;
    }
  }

  Future<T> _save<T>(Future<T> Function() call) async {
    saving = true;
    _notify();
    try {
      return await call();
    } finally {
      saving = false;
      _notify();
    }
  }

  void _notify() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    super.dispose();
  }
}
