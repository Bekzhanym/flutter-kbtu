import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/features/orders/widgets/orders_body.dart';

class OrdersScreen extends StatelessWidget {
  const OrdersScreen({super.key, required this.onOpenMenu});

  final VoidCallback onOpenMenu;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.navOrders)),
      body: OrdersBody(onOpenMenu: onOpenMenu),
    );
  }
}
