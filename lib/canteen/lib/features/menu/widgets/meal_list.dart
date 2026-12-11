import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/widgets/breakpoints.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_card.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_tile.dart';

class MealList extends StatelessWidget {
  const MealList({super.key, required this.meals, required this.onRefresh});

  final List<Meal> meals;
  final Future<void> Function() onRefresh;

  void _open(BuildContext context, Meal meal) =>
      Navigator.of(context).pushNamed(AppRoutes.meal, arguments: meal);

  @override
  Widget build(BuildContext context) {
    return RefreshIndicator(
      onRefresh: onRefresh,
      child: LayoutBuilder(
        builder: (context, box) =>
            box.maxWidth >= Breakpoints.wide ? _grid(context) : _list(context),
      ),
    );
  }

  Widget _list(BuildContext context) => ListView.separated(
    physics: const AlwaysScrollableScrollPhysics(),
    itemCount: meals.length,
    separatorBuilder: (_, _) => const Divider(height: 1),
    itemBuilder: (context, i) =>
        MealTile(meal: meals[i], onTap: () => _open(context, meals[i])),
  );

  Widget _grid(BuildContext context) => GridView.builder(
    physics: const AlwaysScrollableScrollPhysics(),
    padding: const EdgeInsets.all(12),
    gridDelegate: const SliverGridDelegateWithMaxCrossAxisExtent(
      maxCrossAxisExtent: 260,
      childAspectRatio: 0.78,
      crossAxisSpacing: 8,
      mainAxisSpacing: 8,
    ),
    itemCount: meals.length,
    itemBuilder: (context, i) =>
        MealCard(meal: meals[i], onTap: () => _open(context, meals[i])),
  );
}
