import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/money_format.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_image.dart';

class MealTile extends StatelessWidget {
  const MealTile({super.key, required this.meal, required this.onTap});

  final Meal meal;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final category = meal.category;
    return ListTile(
      onTap: onTap,
      leading: ClipRRect(
        borderRadius: BorderRadius.circular(8),
        child: MealImage(meal.thumb, size: 56),
      ),
      title: Text(meal.name, maxLines: 2, overflow: TextOverflow.ellipsis),
      subtitle: Text(
        [
          if (category != null) context.l10n.category(category),
          ?meal.area,
        ].join(' · '),
        maxLines: 1,
        overflow: TextOverflow.ellipsis,
      ),
      trailing: Text(
        meal.price.tenge,
        style: Theme.of(context).textTheme.titleSmall,
      ),
    );
  }
}
