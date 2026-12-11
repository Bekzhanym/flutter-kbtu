import 'package:flutter/material.dart';
import 'package:kbtu_canteen/features/orders/validation/order_validators.dart';

class QuantityStepper extends StatelessWidget {
  const QuantityStepper({
    super.key,
    required this.value,
    required this.onChanged,
  });

  final int value;
  final ValueChanged<int> onChanged;

  @override
  Widget build(BuildContext context) {
    return InputDecorator(
      decoration: const InputDecoration(
        labelText: 'Portions',
        prefixIcon: Icon(Icons.restaurant),
        border: OutlineInputBorder(),
      ),
      child: Row(
        children: [
          IconButton(
            tooltip: 'Fewer',
            onPressed: value > 1 ? () => onChanged(value - 1) : null,
            icon: const Icon(Icons.remove_circle_outline),
          ),
          Expanded(
            child: Text(
              '$value',
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.titleLarge,
            ),
          ),
          IconButton(
            tooltip: 'More',
            onPressed: value < OrderValidators.maxQuantity
                ? () => onChanged(value + 1)
                : null,
            icon: const Icon(Icons.add_circle_outline),
          ),
        ],
      ),
    );
  }
}
