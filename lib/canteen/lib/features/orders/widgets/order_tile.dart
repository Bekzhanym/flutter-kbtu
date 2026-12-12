import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/format/time_format.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_image.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';
import 'package:kbtu_canteen/features/orders/widgets/order_status_chip.dart';

class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.line, required this.onTap});

  final OrderLine line;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = line.order;
    final when = order.pickupAt;
    final total = line.total;
    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: switch (line.meal) {
          final m? => MealImage(m.thumb, size: 48),
          null => const SizedBox.square(
            dimension: 48,
            child: Icon(Icons.restaurant),
          ),
        },
      ),
      title: Text(
        line.title(l10n),
        maxLines: 2,
        overflow: TextOverflow.ellipsis,
      ),
      subtitle: Text(
        [
          '×${order.quantity}',
          '${when.dayLabel(l10n, DateTime.now())} ${when.hm}',
          ?total?.tenge,
        ].join(' · '),
      ),
      trailing: OrderStatusChip(order.status),
    );
  }
}
