import 'package:flutter/material.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:provider/provider.dart';

class OrdersBadgeIcon extends StatelessWidget {
  const OrdersBadgeIcon({super.key, required this.selected});

  final bool selected;

  @override
  Widget build(BuildContext context) {
    final count = context.select<OrdersProvider, int>((p) => p.activeCount);
    return Badge.count(
      count: count,
      isLabelVisible: count > 0,
      child: Icon(selected ? Icons.receipt_long : Icons.receipt_long_outlined),
    );
  }
}
