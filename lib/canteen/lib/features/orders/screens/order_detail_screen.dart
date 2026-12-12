import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/api/api_exception.dart';
import 'package:kbtu_canteen/core/api/api_exception_message.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';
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
    final l10n = context.l10n;
    final yes = await showConfirmDialog(
      context,
      title: l10n.cancelOrderTitle,
      message: l10n.cancelOrderText(line.title(l10n)),
      confirmLabel: l10n.cancelOrder,
    );
    if (!yes || !context.mounted) return;
    await _run(context, l10n.orderCancelled, () async {
      await context.read<OrdersProvider>().cancel(line.order);
    });
  }

  Future<void> _delete(BuildContext context, OrderLine line) async {
    final l10n = context.l10n;
    final yes = await showConfirmDialog(
      context,
      title: l10n.deleteOrderTitle,
      message: l10n.deleteOrderText(line.title(l10n)),
      confirmLabel: l10n.delete,
    );
    if (!yes || !context.mounted) return;
    final navigator = Navigator.of(context);
    final ok = await _run(context, l10n.orderDeleted, () {
      return context.read<OrdersProvider>().delete(line.order.id);
    });
    if (ok) navigator.pop();
  }

  Future<bool> _run(
    BuildContext context,
    String done,
    Future<void> Function() call,
  ) async {
    final l10n = context.l10n;
    final snackbar = AppSnackbar.of(context);
    try {
      await call();
      snackbar.success(done);
      return true;
    } on ApiException catch (e) {
      snackbar.error(l10n.notDone(e.message(l10n)));
      return false;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final line = context.select<OrdersProvider, OrderLine?>(
      (p) => p.lineById(id),
    );
    final busy = context.select<OrdersProvider, bool>((p) => p.saving);
    return Scaffold(
      appBar: AppBar(title: Text(line?.title(l10n) ?? l10n.order)),
      body: line == null
          ? MessageView(
              icon: Icons.search_off,
              title: l10n.orderGoneTitle,
              message: l10n.orderGone,
              actionLabel: l10n.goBack,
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
