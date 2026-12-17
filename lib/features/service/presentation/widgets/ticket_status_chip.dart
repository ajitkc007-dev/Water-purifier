import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../domain/entities/service_ticket.dart';

class TicketStatusChip extends StatelessWidget {
  const TicketStatusChip(this.status, {super.key});

  final TicketStatus status;

  @override
  Widget build(BuildContext context) => StatusChip(status.label, switch (status) {
    TicketStatus.open => AppColors.warning,
    TicketStatus.assigned => AppColors.cerulean,
    TicketStatus.resolved => AppColors.success,
  });
}
