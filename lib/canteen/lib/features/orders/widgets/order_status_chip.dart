import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/features/orders/models/order_status.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip(this.status, {super.key});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    final (bg, fg, label) = switch (status) {
      OrderStatus.placed => (
        scheme.secondaryContainer,
        scheme.onSecondaryContainer,
        l10n.statusPlaced,
      ),
      OrderStatus.ready => (
        scheme.primaryContainer,
        scheme.onPrimaryContainer,
        l10n.statusReady,
      ),
      OrderStatus.collected => (
        scheme.surfaceContainerHighest,
        scheme.onSurfaceVariant,
        l10n.statusCollected,
      ),
      OrderStatus.cancelled => (
        scheme.errorContainer,
        scheme.onErrorContainer,
        l10n.statusCancelled,
      ),
    };
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bg,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.labelMedium?.copyWith(color: fg),
      ),
    );
  }
}
