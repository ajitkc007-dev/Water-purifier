import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/responsive.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../profile/presentation/bloc/theme_cubit.dart';

class AdminShell extends StatelessWidget {
  const AdminShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  static const _items = [
    ('/dashboard', Icons.dashboard_outlined, 'Dashboard'),
    ('/orders', Icons.receipt_long_outlined, 'Orders'),
    ('/dealers', Icons.storefront_outlined, 'Dealers'),
    ('/service', Icons.build_outlined, 'Service'),
  ];

  @override
  Widget build(BuildContext context) {
    final index = _items.indexWhere((e) => e.$1 == location).clamp(0, _items.length - 1);
    void go(int i) => context.go(_items[i].$1);
    return Scaffold(
      appBar: AppBar(
        title: const Text('AquaFrost Admin'),
        actions: [
          IconButton(
            tooltip: 'Theme',
            onPressed: context.read<ThemeCubit>().toggle,
            icon: const Icon(Icons.brightness_6_outlined),
          ),
          IconButton(
            tooltip: 'Sign out',
            onPressed: () => context.read<AuthBloc>().add(const AuthLogoutRequested()),
            icon: const Icon(Icons.logout),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: context.isMobile
          ? child
          : Row(
              children: [
                NavigationRail(
                  extended: context.isDesktop,
                  scrollable: true,
                  selectedIndex: index,
                  onDestinationSelected: go,
                  destinations: [
                    for (final e in _items) NavigationRailDestination(icon: Icon(e.$2), label: Text(e.$3)),
                  ],
                ),
                const VerticalDivider(width: 1),
                Expanded(child: child),
              ],
            ),
      bottomNavigationBar: context.isMobile
          ? NavigationBar(
              selectedIndex: index,
              onDestinationSelected: go,
              destinations: [for (final e in _items) NavigationDestination(icon: Icon(e.$2), label: e.$3)],
            )
          : null,
    );
  }
}
