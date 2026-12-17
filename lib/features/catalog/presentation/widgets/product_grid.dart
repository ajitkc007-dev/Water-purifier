import 'package:flutter/material.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/shimmer_box.dart';
import '../../domain/entities/product.dart';
import 'product_card.dart';

/// Sliver grid whose column count follows the available width.
class ProductSliverGrid extends StatelessWidget {
  const ProductSliverGrid({super.key, required this.products, required this.source, this.loading = false});

  final List<Product> products;
  final String source;
  final bool loading;

  @override
  Widget build(BuildContext context) => SliverPadding(
    padding: const EdgeInsets.all(16),
    sliver: SliverLayoutBuilder(
      builder: (context, constraints) {
        final width = constraints.crossAxisExtent;
        final columns = gridColumns(width);
        final cell = (width - 12 * (columns - 1)) / columns;
        return SliverGrid.builder(
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: columns,
            crossAxisSpacing: 12,
            mainAxisSpacing: 12,
            mainAxisExtent: cell + ProductCard.textHeight(context),
          ),
          itemCount: loading ? columns * 3 : products.length,
          itemBuilder: (_, i) => loading
              ? const ShimmerBox()
              : FadeSlideIn(
                  key: ValueKey(products[i].id),
                  index: i,
                  child: ProductCard(products[i], source: source),
                ),
        );
      },
    ),
  );
}
