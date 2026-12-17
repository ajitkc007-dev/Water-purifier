import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../core/utils/responsive.dart';
import '../../features/cart/presentation/bloc/cart_bloc.dart';

/// Bottom bar on phones, navigation rail on tablets and larger.
class MainShell extends StatelessWidget {
  const MainShell({super.key, required this.shell});

  final StatefulNavigationShell shell;

  static const _items = [
    (Icons.home_outlined, Icons.home, 'Home'),
    (Icons.grid_view_outlined, Icons.grid_view_rounded, 'Shop'),
    (Icons.shopping_cart_outlined, Icons.shopping_cart, 'Cart'),
    (Icons.receipt_long_outlined, Icons.receipt_long, 'Orders'),
    (Icons.person_outline, Icons.person, 'Profile'),
  ];

  void _go(int i) => shell.goBranch(i, initialLocation: i == shell.currentIndex);

  @override
  Widget build(BuildContext context) {
    final units = context.select<CartBloc, int>((b) => b.state.units);
    Widget icon(int i, IconData data) =>
        i == 2 && units > 0 ? Badge(label: Text('$units'), child: Icon(data)) : Icon(data);

    if (context.isMobile) {
      return Scaffold(
        body: shell,
        bottomNavigationBar: NavigationBar(
          selectedIndex: shell.currentIndex,
          onDestinationSelected: _go,
          destinations: [
            for (final (i, item) in _items.indexed)
              NavigationDestination(icon: icon(i, item.$1), selectedIcon: icon(i, item.$2), label: item.$3),
          ],
        ),
      );
    }
    return Scaffold(
      body: SafeArea(
        child: Row(
          children: [
            NavigationRail(
              selectedIndex: shell.currentIndex,
              onDestinationSelected: _go,
              labelType: NavigationRailLabelType.all,
              scrollable: true,
              destinations: [
                for (final (i, item) in _items.indexed)
                  NavigationRailDestination(
                    icon: icon(i, item.$1),
                    selectedIcon: icon(i, item.$2),
                    label: Text(item.$3),
                  ),
              ],
            ),
            const VerticalDivider(width: 1),
            Expanded(child: shell),
          ],
        ),
      ),
    );
  }
}
