import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formatters.dart';
import '../../../service/domain/entities/service_ticket.dart';
import '../../../service/presentation/bloc/service_cubit.dart';
import '../../../service/presentation/widgets/ticket_status_chip.dart';
import '../widgets/admin_table.dart';

class ServiceDeskPage extends StatelessWidget {
  const ServiceDeskPage({super.key});

  @override
  Widget build(BuildContext context) {
    final tickets = context.watch<ServiceCubit>().state;
    return AdminTable(
      title: 'Service desk',
      columns: const ['Ticket', 'Customer', 'Type', 'Product', 'Visit', 'Status', 'Update'],
      rows: [
        for (final t in tickets)
          [
            Text(t.id),
            Text(t.customerName),
            Tooltip(message: t.issue, child: Text(t.type)),
            Text(t.product),
            Text('${shortDate(t.date)}\n${t.slot}'),
            TicketStatusChip(t.status),
            PopupMenuButton<TicketStatus>(
              tooltip: 'Change status',
              icon: const Icon(Icons.edit_outlined),
              onSelected: (s) => context.read<ServiceCubit>().updateStatus(t.id, s),
              itemBuilder: (_) => [
                for (final s in TicketStatus.values) PopupMenuItem(value: s, child: Text(s.label)),
              ],
            ),
          ],
      ],
    );
  }
}
