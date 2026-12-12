import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';

class OrderActions extends StatelessWidget {
  const OrderActions({
    super.key,
    required this.active,
    required this.busy,
    required this.onEdit,
    required this.onCancel,
    required this.onDelete,
  });

  final bool active;
  final bool busy;
  final VoidCallback onEdit;
  final VoidCallback onCancel;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = Theme.of(context).colorScheme.error;
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          if (active) ...[
            FilledButton.tonalIcon(
              onPressed: busy ? null : onEdit,
              icon: const Icon(Icons.edit_outlined),
              label: Text(l10n.change),
            ),
            const SizedBox(height: 8),
            OutlinedButton.icon(
              onPressed: busy ? null : onCancel,
              icon: const Icon(Icons.block),
              label: Text(l10n.cancelOrder),
            ),
            const SizedBox(height: 8),
          ],
          TextButton.icon(
            style: TextButton.styleFrom(foregroundColor: error),
            onPressed: busy ? null : onDelete,
            icon: const Icon(Icons.delete_outline),
            label: Text(l10n.deleteFromHistory),
          ),
        ],
      ),
    );
  }
}
