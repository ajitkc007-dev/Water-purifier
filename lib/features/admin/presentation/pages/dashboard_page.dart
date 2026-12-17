import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../dealer/presentation/bloc/dealers_cubit.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/presentation/bloc/orders_bloc.dart';
import '../../../orders/presentation/widgets/order_status_chip.dart';
import '../../../service/domain/entities/service_ticket.dart';
import '../../../service/presentation/bloc/service_cubit.dart';

class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});

  @override
  Widget build(BuildContext context) {
    final orders = context.watch<OrdersBloc>().state.orders;
    final pending = context
        .watch<DealersCubit>()
        .state
        .where((d) => d.dealerStatus == DealerStatus.pending)
        .length;
    final open = context.watch<ServiceCubit>().state.where((t) => t.status != TicketStatus.resolved).length;
    final revenue = orders
        .where((o) => o.status != OrderStatus.cancelled)
        .fold<int>(0, (s, o) => s + o.total);
    final stats = [
      ('Revenue', inr(revenue), Icons.currency_rupee),
      ('Orders', '${orders.length}', Icons.receipt_long_outlined),
      ('Pending dealers', '$pending', Icons.storefront_outlined),
      ('Open tickets', '$open', Icons.build_outlined),
    ];
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        Text('Dashboard', style: Theme.of(context).textTheme.headlineMedium),
        const SizedBox(height: 12),
        LayoutBuilder(
          builder: (_, c) {
            final columns = c.maxWidth > 900 ? 4 : (c.maxWidth > 420 ? 2 : 1);
            final width = (c.maxWidth - 12 * (columns - 1)) / columns;
            return Wrap(
              spacing: 12,
              runSpacing: 12,
              children: [
                for (final (i, s) in stats.indexed)
                  SizedBox(
                    width: width,
                    child: FadeSlideIn(
                      index: i,
                      child: Card(
                        child: ListTile(
                          contentPadding: const EdgeInsets.all(16),
                          leading: CircleAvatar(
                            backgroundColor: AppColors.arctic,
                            child: Icon(s.$3, color: Colors.white),
                          ),
                          title: Text(s.$1),
                          subtitle: Text(
                            s.$2,
                            style: Theme.of(context).textTheme.headlineSmall?.copyWith(fontFamily: 'Inter'),
                          ),
                        ),
                      ),
                    ),
                  ),
              ],
            );
          },
        ),
        const SectionHeader('Recent orders'),
        Card(
          child: Column(
            children: [
              for (final o in orders.take(5))
                ListTile(
                  title: Text('${o.id} · ${o.customerName}'),
                  subtitle: Text(inr(o.total)),
                  trailing: OrderStatusChip(o.status),
                ),
            ],
          ),
        ),
      ],
    );
  }
}
