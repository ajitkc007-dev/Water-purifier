import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../../auth/domain/entities/app_user.dart';
import '../../../dealer/presentation/bloc/dealers_cubit.dart';
import '../widgets/admin_table.dart';

class DealersPage extends StatelessWidget {
  const DealersPage({super.key});

  @override
  Widget build(BuildContext context) {
    final dealers = context.watch<DealersCubit>().state;
    final cubit = context.read<DealersCubit>();
    return AdminTable(
      title: 'Dealer approvals',
      columns: const ['Shop', 'Owner', 'Email', 'Phone', 'Status', 'Action'],
      rows: [
        for (final d in dealers)
          [
            Text(d.shopName ?? '-'),
            Text(d.name),
            Text(d.email),
            Text(d.phone),
            switch (d.dealerStatus ?? DealerStatus.pending) {
              DealerStatus.pending => const StatusChip('Pending', AppColors.warning),
              DealerStatus.approved => const StatusChip('Approved', AppColors.success),
              DealerStatus.rejected => const StatusChip('Rejected', AppColors.danger),
            },
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                IconButton(
                  tooltip: 'Approve',
                  onPressed: d.dealerStatus == DealerStatus.approved
                      ? null
                      : () => cubit.setStatus(d.id, DealerStatus.approved),
                  icon: const Icon(Icons.check_circle_outline),
                ),
                IconButton(
                  tooltip: 'Reject',
                  onPressed: d.dealerStatus == DealerStatus.rejected
                      ? null
                      : () => cubit.setStatus(d.id, DealerStatus.rejected),
                  icon: const Icon(Icons.cancel_outlined),
                ),
              ],
            ),
          ],
      ],
    );
  }
}
