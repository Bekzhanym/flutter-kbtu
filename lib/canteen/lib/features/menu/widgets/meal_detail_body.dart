import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/widgets/breakpoints.dart';
import 'package:kbtu_canteen/core/widgets/error_view.dart';
import 'package:kbtu_canteen/core/widgets/loading_view.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/providers/meal_detail_provider.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_facts.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_image.dart';
import 'package:provider/provider.dart';

class MealDetailBody extends StatelessWidget {
  const MealDetailBody({super.key, required this.onOrder});

  final ValueChanged<Meal> onOrder;

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MealDetailProvider>();
    final meal = p.meal;
    if (p.error case final e? when meal == null || !meal.isFull) {
      return ErrorView(
        error: e,
        onRetry: context.read<MealDetailProvider>().load,
      );
    }
    if (meal == null) return LoadingView(label: context.l10n.dishLoading);
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= Breakpoints.wide
          ? _wide(meal, p.loading)
          : _narrow(meal, p.loading),
    );
  }

  Widget _facts(Meal meal, bool loading) => Column(
    crossAxisAlignment: CrossAxisAlignment.stretch,
    children: [
      if (loading) const LinearProgressIndicator(),
      MealFacts(meal: meal, onOrder: () => onOrder(meal)),
    ],
  );

  Widget _narrow(Meal meal, bool loading) => ListView(
    children: [
      AspectRatio(aspectRatio: 16 / 10, child: MealImage(meal.thumb)),
      _facts(meal, loading),
    ],
  );

  Widget _wide(Meal meal, bool loading) => Row(
    crossAxisAlignment: CrossAxisAlignment.start,
    children: [
      Expanded(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(16),
            child: AspectRatio(aspectRatio: 1, child: MealImage(meal.thumb)),
          ),
        ),
      ),
      Expanded(
        child: SingleChildScrollView(child: _facts(meal, loading)),
      ),
    ],
  );
}
