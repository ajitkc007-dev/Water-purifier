import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/water_background.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../orders/presentation/bloc/orders_bloc.dart';

class DealerDashboard extends StatelessWidget {
  const DealerDashboard({super.key});

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthBloc>().state.user;
    if (user == null) return const SizedBox.shrink();
    final orders = context.watch<OrdersBloc>().state.forUser(user.id);
    final spent = orders.fold<int>(0, (s, o) => s + o.total);
    Widget stat(String label, String value) => Expanded(
      child: Column(
        children: [
          FittedBox(
            child: Text(
              value,
              style: const TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w800),
            ),
          ),
          Text(label, style: const TextStyle(color: Colors.white70)),
        ],
      ),
    );
    return Padding(
      padding: const EdgeInsets.all(16),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(28),
        child: WaterBackground(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Text(
                  user.shopName ?? user.name,
                  style: const TextStyle(
                    fontFamily: 'Cormorant',
                    fontSize: 28,
                    fontWeight: FontWeight.w700,
                    color: Colors.white,
                  ),
                ),
                const Text('Wholesale prices are active', style: TextStyle(color: Colors.white70)),
                const SizedBox(height: 14),
                Row(children: [stat('Orders', '${orders.length}'), stat('Purchases', inr(spent))]),
                const SizedBox(height: 14),
                FilledButton.tonalIcon(
                  onPressed: () => context.push('/bulk-order'),
                  icon: const Icon(Icons.inventory_2_outlined),
                  label: const Text('Place bulk order'),
                ),
                const SizedBox(height: 16),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
