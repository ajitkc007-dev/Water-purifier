import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formatters.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../domain/entities/product.dart';

/// Shows retail price, or wholesale price with retail struck through for dealers.
class PriceTag extends StatelessWidget {
  const PriceTag(this.product, {super.key, this.large = false});

  final Product product;
  final bool large;

  @override
  Widget build(BuildContext context) {
    final dealer = context.select<AuthBloc, bool>((b) => b.state.isDealer);
    final theme = Theme.of(context);
    final style =
        (large ? theme.textTheme.headlineSmall?.copyWith(fontFamily: 'Inter') : theme.textTheme.titleMedium)
            ?.copyWith(fontWeight: FontWeight.w800, color: theme.colorScheme.primary);
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(inr(product.priceFor(dealer: dealer)), style: style),
          if (dealer) ...[
            const SizedBox(width: 6),
            Text(
              inr(product.price),
              style: theme.textTheme.bodySmall?.copyWith(decoration: TextDecoration.lineThrough),
            ),
          ],
        ],
      ),
    );
  }
}
