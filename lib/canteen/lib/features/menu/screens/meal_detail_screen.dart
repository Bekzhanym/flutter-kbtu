import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/format/time_format.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/routes/app_routes.dart';
import 'package:kbtu_canteen/core/snackbar/app_snackbar.dart';
import 'package:kbtu_canteen/features/menu/models/meal_model.dart';
import 'package:kbtu_canteen/features/menu/providers/meal_detail_provider.dart';
import 'package:kbtu_canteen/features/menu/repository/meal_repository.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_detail_body.dart';
import 'package:kbtu_canteen/features/orders/models/order_model.dart';
import 'package:provider/provider.dart';

class MealDetailScreen extends StatelessWidget {
  const MealDetailScreen({super.key, required this.id, this.preview});

  final String id;
  final Meal? preview;

  Future<void> _order(BuildContext context, Meal meal) async {
    final saved = await Navigator.of(
      context,
    ).pushNamed<Order>(AppRoutes.orderForm, arguments: meal);
    if (saved == null || !context.mounted) return;
    final l10n = context.l10n;
    final when = saved.pickupAt;
    AppSnackbar.of(context).success(
      l10n.ordered(
        when.dayLabel(l10n, DateTime.now()).toLowerCase(),
        when.hm,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return ChangeNotifierProvider(
      create: (context) => MealDetailProvider(
        context.read<MealRepository>(),
        id,
        preview: preview,
      )..loadIfNeeded(),
      child: Scaffold(
        appBar: AppBar(title: Text(preview?.name ?? context.l10n.dish)),
        body: MealDetailBody(onOrder: (meal) => _order(context, meal)),
      ),
    );
  }
}
