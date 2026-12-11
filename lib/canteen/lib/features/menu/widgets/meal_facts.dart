import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/widgets/section_title.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';

class MealFacts extends StatelessWidget {
  const MealFacts({super.key, required this.meal, required this.onOrder});

  final Meal meal;
  final VoidCallback onOrder;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
          child: Text(meal.name, style: theme.textTheme.headlineSmall),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (meal.category case final c?) Chip(label: Text(c)),
              if (meal.area case final a?) Chip(label: Text(a)),
              Chip(
                avatar: const Icon(Icons.payments_outlined, size: 18),
                label: Text(meal.price.tenge),
              ),
            ],
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: FilledButton.icon(
            onPressed: onOrder,
            icon: const Icon(Icons.add_shopping_cart),
            label: const Text('Order for pickup'),
          ),
        ),
        if (meal.ingredients.isNotEmpty) ...[
          const SectionTitle('Ingredients'),
          for (final i in meal.ingredients)
            ListTile(
              dense: true,
              leading: const Icon(Icons.circle, size: 8),
              title: Text(i.name),
              trailing: Text(i.measure),
            ),
        ],
        if (meal.instructions case final text?) ...[
          const SectionTitle('How it is cooked'),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
            child: Text(text),
          ),
        ],
      ],
    );
  }
}
