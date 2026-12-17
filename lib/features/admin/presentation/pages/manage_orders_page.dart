import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formatters.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/presentation/bloc/orders_bloc.dart';
import '../../../orders/presentation/widgets/order_status_chip.dart';
import '../widgets/admin_table.dart';

class ManageOrdersPage extends StatefulWidget {
  const ManageOrdersPage({super.key});

  @override
  State<ManageOrdersPage> createState() => _ManageOrdersPageState();
}

class _ManageOrdersPageState extends State<ManageOrdersPage> {
  OrderStatus? _filter;

  @override
  Widget build(BuildContext context) {
    final orders = context
        .watch<OrdersBloc>()
        .state
        .orders
        .where((o) => _filter == null || o.status == _filter)
        .toList();
    return AdminTable(
      title: 'Orders',
      header: Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: Wrap(
          spacing: 8,
          runSpacing: 8,
          children: [
            for (final s in <OrderStatus?>[null, ...OrderStatus.values])
              ChoiceChip(
                label: Text(s?.label ?? 'All'),
                selected: _filter == s,
                onSelected: (_) => setState(() => _filter = s),
              ),
          ],
        ),
      ),
      columns: const ['Order', 'Date', 'Customer', 'Type', 'Units', 'Total', 'Status', 'Update'],
      rows: [
        for (final o in orders)
          [
            Text(o.id),
            Text(shortDate(o.createdAt)),
            Text(o.customerName),
            Text(o.isDealer ? 'Dealer' : 'Customer'),
            Text('${o.units}'),
            Text(inr(o.total)),
            OrderStatusChip(o.status),
            PopupMenuButton<OrderStatus>(
              tooltip: 'Change status',
              icon: const Icon(Icons.edit_outlined),
              onSelected: (s) => context.read<OrdersBloc>().add(OrderStatusChanged(o.id, s)),
              itemBuilder: (_) => [
                for (final s in OrderStatus.values) PopupMenuItem(value: s, child: Text(s.label)),
              ],
            ),
          ],
      ],
    );
  }
}
