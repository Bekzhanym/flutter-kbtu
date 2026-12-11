import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/widgets/confirm_dialog.dart';
import 'package:kbtu_canteen/core/widgets/message_view.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_image.dart';
import 'package:kbtu_canteen/features/orders/models/order_line.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/widgets/order_actions.dart';
import 'package:kbtu_canteen/features/orders/widgets/order_facts.dart';
import 'package:kbtu_canteen/features/orders/widgets/order_status_chip.dart';
import 'package:provider/provider.dart';

class OrderDetailScreen extends StatelessWidget {
  const OrderDetailScreen({super.key, required this.id});

  final String id;

  Future<void> _edit(BuildContext context, OrderLine line) =>
      Navigator.of(context).pushNamed(AppRoutes.orderForm, arguments: line);

  Future<void> _cancel(BuildContext context, OrderLine line) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Cancel this order?',
      message: '${line.title} will not be cooked for you.',
      confirmLabel: 'Cancel order',
    );
    if (!yes || !context.mounted) return;
    await _run(context, 'Order cancelled.', () async {
      await context.read<OrdersProvider>().cancel(line.order);
    });
  }

  Future<void> _delete(BuildContext context, OrderLine line) async {
    final yes = await showConfirmDialog(
      context,
      title: 'Delete this order?',
      message: '${line.title} will disappear from your history.',
      confirmLabel: 'Delete',
    );
    if (!yes || !context.mounted) return;
    final navigator = Navigator.of(context);
    final ok = await _run(context, 'Order deleted.', () {
      return context.read<OrdersProvider>().delete(line.order.id);
    });
    if (ok) navigator.pop();
  }

  Future<bool> _run(
    BuildContext context,
    String done,
    Future<void> Function() call,
  ) async {
    final messenger = ScaffoldMessenger.of(context);
    try {
      await call();
      messenger.showSnackBar(SnackBar(content: Text(done)));
      return true;
    } on ApiException catch (e) {
      messenger.showSnackBar(SnackBar(content: Text('Not done. ${e.message}')));
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final line = context.select<OrdersProvider, OrderLine?>(
      (p) => p.lineById(id),
    );
    final busy = context.select<OrdersProvider, bool>((p) => p.saving);
    return Scaffold(
      appBar: AppBar(title: Text(line?.title ?? 'Order')),
      body: line == null
          ? MessageView(
              icon: Icons.search_off,
              title: 'This order is gone',
              message: 'It was deleted. Go back to your orders.',
              actionLabel: 'Go back',
              actionIcon: Icons.arrow_back,
              onAction: () => Navigator.of(context).maybePop(),
            )
          : ListView(
              children: [
                if (line.meal case final m?)
                  AspectRatio(aspectRatio: 16 / 9, child: MealImage(m.thumb)),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
                  child: Align(
                    alignment: Alignment.centerLeft,
                    child: OrderStatusChip(line.order.status),
                  ),
                ),
                OrderFacts(line: line),
                OrderActions(
                  active: line.order.status.isActive,
                  busy: busy,
                  onEdit: () => _edit(context, line),
                  onCancel: () => _cancel(context, line),
                  onDelete: () => _delete(context, line),
                ),
              ],
            ),
    );
  }
}
