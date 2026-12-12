import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';

class OrdersSummary extends StatelessWidget {
  const OrdersSummary({super.key, required this.active, required this.total});

  final int active;
  final int total;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              active == 0 ? l10n.nothingWaiting : l10n.waitingForPickup(active),
              style: theme.textTheme.titleSmall,
            ),
          ),
          if (active > 0)
            Text(l10n.toPay(total.tenge), style: theme.textTheme.titleSmall),
        ],
      ),
    );
  }
}
