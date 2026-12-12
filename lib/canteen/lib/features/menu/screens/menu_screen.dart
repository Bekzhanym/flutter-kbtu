import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/l10n/l10n_context.dart';
import 'package:kbtu_canteen/core/widgets/stale_banner.dart';
import 'package:kbtu_canteen/features/menu/providers/menu_provider.dart';
import 'package:kbtu_canteen/features/menu/widgets/category_chips.dart';
import 'package:kbtu_canteen/features/menu/widgets/menu_body.dart';
import 'package:kbtu_canteen/features/menu/widgets/menu_search_field.dart';
import 'package:kbtu_canteen/features/settings/providers/settings_provider.dart';
import 'package:provider/provider.dart';

class MenuScreen extends StatefulWidget {
  const MenuScreen({super.key});

  @override
  State<MenuScreen> createState() => _MenuScreenState();
}

class _MenuScreenState extends State<MenuScreen> {
  final _search = TextEditingController();

  Future<void> _selectCategory(String name) async {
    _search.clear();
    final settings = context.read<SettingsProvider>();
    await context.read<MenuProvider>().selectCategory(name);
    await settings.setLastCategory(name);
  }

  Future<void> _clearSearch() {
    _search.clear();
    return context.read<MenuProvider>().clearSearch();
  }

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.watch<MenuProvider>();
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.appTitle)),
      body: Column(
        children: [
          MenuSearchField(
            controller: _search,
            onChanged: context.read<MenuProvider>().onQueryChanged,
            onClear: _clearSearch,
          ),
          if (!p.isSearching)
            CategoryChips(
              categories: p.categories,
              selected: p.category,
              onSelected: _selectCategory,
            ),
          if (p.fromCache && p.error == null)
            StaleBanner(onRetry: context.read<MenuProvider>().load),
          Expanded(child: MenuBody(onClearSearch: _clearSearch)),
        ],
      ),
    );
  }
}
