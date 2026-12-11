import 'package:flutter/material.dart';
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
    final p = context.watch<MenuProvider>();
    final menu = context.read<MenuProvider>();

    if (p.loading && p.items.isEmpty) {
      return const LoadingView(label: 'Loading the menu…');
    }
    if (p.error case final e?) {
      return ErrorView(error: e, onRetry: menu.load);
    }
    if (p.items.isEmpty) {
      return p.isSearching
          ? EmptyView(
              icon: Icons.search_off,
              title: 'Nothing found',
              message: 'No dish matches "${p.query}".',
              actionLabel: 'Clear search',
              actionIcon: Icons.close,
              onAction: onClearSearch,
            )
          : EmptyView(
              icon: Icons.no_meals_outlined,
              title: 'No dishes here today',
              message: 'This category is empty. Pull to refresh or try again.',
              actionLabel: 'Refresh',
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
