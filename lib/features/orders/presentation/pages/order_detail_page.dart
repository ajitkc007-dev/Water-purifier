import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../catalog/presentation/widgets/product_image.dart';
import '../../domain/entities/order.dart';
import '../bloc/orders_bloc.dart';
import '../widgets/order_status_chip.dart';

class OrderDetailPage extends StatelessWidget {
  const OrderDetailPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) {
    final order = context.watch<OrdersBloc>().state.byId(orderId);
    if (order == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const EmptyState(icon: Icons.search_off, title: 'Order not found'),
      );
    }
    final colors = Theme.of(context).colorScheme;
    const steps = [OrderStatus.placed, OrderStatus.confirmed, OrderStatus.shipped, OrderStatus.delivered];
    return Scaffold(
      appBar: AppBar(title: Text(order.id)),
      body: ContentBox(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Row(
              children: [
                Expanded(child: Text(shortDate(order.createdAt))),
                OrderStatusChip(order.status),
              ],
            ),
            if (order.status != OrderStatus.cancelled)
              for (final s in steps)
                ListTile(
                  dense: true,
                  leading: Icon(
                    s.index <= order.status.index ? Icons.check_circle : Icons.circle_outlined,
                    color: s.index <= order.status.index ? colors.primary : colors.outlineVariant,
                  ),
                  title: Text(s.label),
                ),
            const SizedBox(height: 8),
            Card(
              child: Column(
                children: [
                  for (final l in order.lines)
                    ListTile(
                      leading: ProductImage(l.imageUrl, size: 48),
                      title: Text(l.name),
                      subtitle: Text('${l.quantity} × ${inr(l.unitPrice)}'),
                      trailing: Text(inr(l.total)),
                    ),
                ],
              ),
            ),
            const SizedBox(height: 12),
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SummaryRow('Total', inr(order.total), bold: true),
                    SummaryRow('Payment', order.paymentMethod),
                    const Divider(),
                    Text(order.address),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
