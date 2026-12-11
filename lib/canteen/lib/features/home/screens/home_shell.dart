import 'package:flutter/material.dart';
import 'package:kbtu_canteen/core/widgets/breakpoints.dart';
import 'package:kbtu_canteen/features/home/widgets/orders_badge_icon.dart';
import 'package:kbtu_canteen/features/menu/screens/menu_screen.dart';
import 'package:kbtu_canteen/features/orders/providers/orders_provider.dart';
import 'package:kbtu_canteen/features/orders/screens/orders_screen.dart';
import 'package:kbtu_canteen/features/settings/screens/settings_screen.dart';
import 'package:provider/provider.dart';

class HomeShell extends StatefulWidget {
  const HomeShell({super.key});

  @override
  State<HomeShell> createState() => _HomeShellState();
}

class _HomeShellState extends State<HomeShell> {
  int _tab = 0;

  static const _labels = ['Menu', 'My orders', 'Settings'];

  @override
  void initState() {
    super.initState();
    context.read<OrdersProvider>().load();
  }

  void _go(int tab) => setState(() => _tab = tab);

  Widget _icon(int i, bool selected) => switch (i) {
    0 => Icon(
      selected ? Icons.restaurant_menu : Icons.restaurant_menu_outlined,
    ),
    1 => OrdersBadgeIcon(selected: selected),
    _ => Icon(selected ? Icons.settings : Icons.settings_outlined),
  };

  @override
  Widget build(BuildContext context) {
    final pages = IndexedStack(
      index: _tab,
      children: [
        const MenuScreen(),
        OrdersScreen(onOpenMenu: () => _go(0)),
        const SettingsScreen(),
      ],
    );
    return LayoutBuilder(
      builder: (context, box) => box.maxWidth >= Breakpoints.wide
          ? Scaffold(
              body: Row(
                children: [
                  _rail(),
                  Expanded(child: pages),
                ],
              ),
            )
          : Scaffold(body: pages, bottomNavigationBar: _bar()),
    );
  }

  Widget _bar() => NavigationBar(
    selectedIndex: _tab,
    onDestinationSelected: _go,
    destinations: [
      for (var i = 0; i < _labels.length; i++)
        NavigationDestination(
          icon: _icon(i, false),
          selectedIcon: _icon(i, true),
          label: _labels[i],
        ),
    ],
  );

  Widget _rail() => SafeArea(
    child: NavigationRail(
      selectedIndex: _tab,
      onDestinationSelected: _go,
      labelType: NavigationRailLabelType.all,
      destinations: [
        for (var i = 0; i < _labels.length; i++)
          NavigationRailDestination(
            icon: _icon(i, false),
            selectedIcon: _icon(i, true),
            label: Text(_labels[i]),
          ),
      ],
    ),
  );
}
