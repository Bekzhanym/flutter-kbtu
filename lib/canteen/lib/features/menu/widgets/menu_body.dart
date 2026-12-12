import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/widgets/empty_view.dart';
import 'package:kbtu_canteen/core/widgets/error_view.dart';
import 'package:kbtu_canteen/core/widgets/loading_view.dart';
import 'package:kbtu_canteen/features/menu/providers/menu_provider.dart';
import 'package:kbtu_canteen/features/menu/widgets/meal_list.dart';
import 'package:provider/provider.dart';

class MenuBody extends StatelessWidget {
  const MenuBody({super.key, required this.onClearSearch});

  final VoidCallback onClearSearch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final p = context.watch<MenuProvider>();
    final menu = context.read<MenuProvider>();

    if (p.loading && p.items.isEmpty) {
      return LoadingView(label: l10n.menuLoading);
    }
    if (p.error case final e?) {
      return ErrorView(error: e, onRetry: menu.load);
    }
    if (p.items.isEmpty) {
      return p.isSearching
          ? EmptyView(
              icon: Icons.search_off,
              title: l10n.nothingFound,
              message: l10n.noMatch(p.query),
              actionLabel: l10n.clearSearch,
              actionIcon: Icons.close,
              onAction: onClearSearch,
            )
          : EmptyView(
              icon: Icons.no_meals_outlined,
              title: l10n.categoryEmptyTitle,
              message: l10n.categoryEmpty,
              actionLabel: l10n.refresh,
              actionIcon: Icons.refresh,
              onAction: menu.load,
            );
    }
    return Stack(
      children: [
        MealList(meals: p.items, onRefresh: menu.load),
        if (p.loading) const LinearProgressIndicator(),
      ],
    );
  }
}
