import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../catalog/presentation/widgets/product_image.dart';
import '../bloc/orders_bloc.dart';
import '../widgets/order_status_chip.dart';

class OrdersPage extends StatelessWidget {
  const OrdersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AuthBloc, String>((b) => b.state.user?.id ?? '');
    final state = context.watch<OrdersBloc>().state;
    final orders = state.forUser(userId);
    return Scaffold(
      appBar: AppBar(title: const Text('Order history')),
      body: state.loading
          ? const Center(child: CircularProgressIndicator())
          : orders.isEmpty
          ? EmptyState(
              icon: Icons.receipt_long_outlined,
              title: 'No orders yet',
              actionLabel: 'Shop now',
              onAction: () => context.go('/shop'),
            )
          : ContentBox(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: orders.length,
                separatorBuilder: (_, _) => const SizedBox(height: 12),
                itemBuilder: (_, i) {
                  final o = orders[i];
                  return FadeSlideIn(
                    index: i,
                    child: Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(12),
                        leading: ClipRRect(
                          borderRadius: BorderRadius.circular(12),
                          child: ProductImage(o.lines.first.imageUrl, size: 56),
                        ),
                        title: Text(o.lines.first.name, maxLines: 1, overflow: TextOverflow.ellipsis),
                        subtitle: Text(
                          '${o.id} · ${shortDate(o.createdAt)}\n${o.units} items · ${inr(o.total)}',
                        ),
                        trailing: OrderStatusChip(o.status),
                        onTap: () => context.push('/order/${o.id}'),
                      ),
                    ),
                  );
                },
              ),
            ),
    );
  }
}
