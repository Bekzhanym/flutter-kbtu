import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';

class OrdersSummary extends StatelessWidget {
  const OrdersSummary({super.key, required this.active, required this.total});

  final int active;
  final int total;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(
              active == 0
                  ? 'Nothing waiting for you'
                  : '$active waiting for pickup',
              style: theme.textTheme.titleSmall,
            ),
          ),
          if (active > 0)
            Text('To pay: ${total.tenge}', style: theme.textTheme.titleSmall),
        ],
      ),
    );
  }
}
