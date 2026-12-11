import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/day_format.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/format/time_format.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';

class OrderFacts extends StatelessWidget {
  const OrderFacts({super.key, required this.line});

  final OrderLine line;

  Widget _row(IconData icon, String label, String value) => ListTile(
    leading: Icon(icon),
    title: Text(value),
    subtitle: Text(label),
  );

  @override
  Widget build(BuildContext context) {
    final order = line.order;
    final now = DateTime.now();
    final price = line.meal?.price;
    final total = line.total;
    return Column(
      children: [
        _row(Icons.restaurant, 'Portions', '${order.quantity}'),
        _row(
          Icons.schedule,
          'Pickup',
          '${order.pickupAt.dayLabel(now)}, ${order.pickupAt.hm}',
        ),
        if (price != null && total != null)
          _row(
            Icons.payments_outlined,
            'To pay at the counter',
            '${price.tenge} × ${order.quantity} = ${total.tenge}',
          ),
        if (order.comment case final c?)
          _row(Icons.chat_bubble_outline, 'Comment', c),
        _row(
          Icons.history,
          'Ordered',
          '${order.createdAt.dayMonthYear}, ${order.createdAt.hm}',
        ),
      ],
    );
  }
}
