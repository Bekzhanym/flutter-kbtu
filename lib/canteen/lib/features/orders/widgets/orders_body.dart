import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/widgets/empty_view.dart';
import 'package:kbtu_canteen/core/widgets/error_view.dart';
import 'package:kbtu_canteen/core/widgets/loading_view.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/widgets/order_tile.dart';
import 'package:kbtu_canteen/features/orders/widgets/orders_summary.dart';
import 'package:kbtu_canteen/features/orders/widgets/refresh_failed_bar.dart';
import 'package:provider/provider.dart';

class OrdersBody extends StatelessWidget {
  const OrdersBody({super.key, required this.onOpenMenu});

  final VoidCallback onOpenMenu;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<OrdersProvider>();
    final orders = context.read<OrdersProvider>();
    final lines = p.lines;

    if (p.loading && lines.isEmpty) {
      return LoadingView(label: l10n.ordersLoading);
    }
    if (p.error case final e? when lines.isEmpty) {
      return ErrorView(error: e, onRetry: orders.load);
    }
    if (lines.isEmpty) {
      return EmptyView(
        icon: Icons.receipt_long_outlined,
        title: l10n.ordersEmptyTitle,
        message: l10n.ordersEmpty,
        actionLabel: l10n.openMenu,
        actionIcon: Icons.restaurant_menu,
        onAction: onOpenMenu,
      );
    }
    return Column(
      children: [
        if (p.error case final e?)
          RefreshFailedBar(error: e, onRetry: orders.load),
        if (p.loading) const LinearProgressIndicator(),
        OrdersSummary(active: p.activeCount, total: p.activeTotal),
        Expanded(
          child: RefreshIndicator(
            onRefresh: orders.load,
            child: ListView.separated(
              physics: const AlwaysScrollableScrollPhysics(),
              itemCount: lines.length,
              separatorBuilder: (_, _) => const Divider(height: 1),
              itemBuilder: (context, i) => OrderTile(
                line: lines[i],
                onTap: () => Navigator.of(
                  context,
                ).pushNamed(AppRoutes.order, arguments: lines[i].order.id),
              ),
            ),
          ),
        ),
      ],
    );
  }
}
