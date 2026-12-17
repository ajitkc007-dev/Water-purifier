import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/common.dart';
import '../../domain/entities/order.dart';

class OrderStatusChip extends StatelessWidget {
  const OrderStatusChip(this.status, {super.key});

  final OrderStatus status;

  @override
  Widget build(BuildContext context) => StatusChip(status.label, switch (status) {
    OrderStatus.placed => AppColors.warning,
    OrderStatus.confirmed || OrderStatus.shipped => AppColors.cerulean,
    OrderStatus.delivered => AppColors.success,
    OrderStatus.cancelled => AppColors.danger,
  });
}
