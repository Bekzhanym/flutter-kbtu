import 'package:kbtu_canteen/core/l10n/generated/app_localizations.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';

class OrderLine {
  const OrderLine(this.order, this.meal);

  final Order order;
  final Meal? meal;

  String title(AppLocalizations l10n) =>
      meal?.name ?? l10n.dishNumber(order.mealId);

  int? get total => switch (meal) {
    final m? => m.price * order.quantity,
    null => null,
  };

  static List<OrderLine> join(List<Order> orders, Map<String, Meal> meals) {
    final lines = [for (final o in orders) OrderLine(o, meals[o.mealId])];
    return lines..sort(_byUrgency);
  }

  static int activeTotal(List<OrderLine> lines) => lines
      .where((l) => l.order.status.isActive)
      .fold(0, (sum, l) => sum + (l.total ?? 0));

  static int _byUrgency(OrderLine a, OrderLine b) {
    final active = a.order.status.isActive;
    if (active != b.order.status.isActive) return active ? -1 : 1;
    final byTime = a.order.pickupAt.compareTo(b.order.pickupAt);
    return active ? byTime : -byTime;
  }
}
