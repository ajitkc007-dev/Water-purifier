import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/common.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../domain/entities/product.dart';
import 'price_tag.dart';
import 'product_image.dart';

class ProductCard extends StatefulWidget {
  const ProductCard(this.product, {super.key, required this.source});

  final Product product;

  /// Distinguishes Hero tags when one product appears in several lists.
  final String source;

  /// Height needed below the square image.
  static double textHeight(BuildContext context) => MediaQuery.textScalerOf(context).scale(112);

  @override
  State<ProductCard> createState() => _ProductCardState();
}

class _ProductCardState extends State<ProductCard> {
  bool _pressed = false;

  @override
  Widget build(BuildContext context) {
    final p = widget.product;
    final tag = '${widget.source}-${p.id}';
    return AnimatedScale(
      scale: _pressed ? .96 : 1,
      duration: const Duration(milliseconds: 120),
      child: Card(
        child: InkWell(
          onHighlightChanged: (v) => setState(() => _pressed = v),
          onTap: () => context.push('/product/${p.id}?h=$tag'),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              AspectRatio(
                aspectRatio: 1,
                child: Hero(tag: tag, child: ProductImage(p.imageUrl)),
              ),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.fromLTRB(10, 8, 6, 4),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: Text(
                          p.name,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: const TextStyle(fontWeight: FontWeight.w600),
                        ),
                      ),
                      Row(
                        children: [
                          Expanded(child: PriceTag(p)),
                          IconButton.filledTonal(
                            tooltip: 'Add to cart',
                            visualDensity: VisualDensity.compact,
                            icon: const Icon(Icons.add_shopping_cart, size: 18),
                            onPressed: () {
                              context.read<CartBloc>().add(CartItemAdded(p));
                              showMessage(context, '${p.name} added to cart');
                            },
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
