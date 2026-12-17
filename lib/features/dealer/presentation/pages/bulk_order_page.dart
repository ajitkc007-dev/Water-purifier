import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../catalog/presentation/bloc/catalog_bloc.dart';
import '../../../catalog/presentation/widgets/price_tag.dart';
import '../../../catalog/presentation/widgets/product_image.dart';

/// Quick-entry list: set quantities for many products, then review in the cart.
class BulkOrderPage extends StatelessWidget {
  const BulkOrderPage({super.key});

  @override
  Widget build(BuildContext context) {
    final products = context.watch<CatalogBloc>().state.all;
    final cart = context.watch<CartBloc>().state;
    final quantities = {for (final i in cart.items) i.product.id: i.quantity};
    return Scaffold(
      appBar: AppBar(title: const Text('Bulk order')),
      body: ContentBox(
        child: ListView.builder(
          padding: const EdgeInsets.all(12),
          itemCount: products.length,
          itemBuilder: (_, i) {
            final p = products[i];
            final qty = quantities[p.id] ?? 0;
            return Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(8),
                  child: Row(
                    children: [
                      ProductImage(p.imageUrl, size: 60),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(p.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                            PriceTag(p),
                          ],
                        ),
                      ),
                      QuantityStepper(
                        value: qty,
                        min: 0,
                        onChanged: (v) => context.read<CartBloc>().add(
                          qty == 0 ? CartItemAdded(p, v) : CartQuantityChanged(p.id, v),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: AppButton(
            label: '${cart.units} units · ${inr(cart.subtotal(dealer: true))} · Review cart',
            onPressed: cart.items.isEmpty ? null : () => context.go('/cart'),
          ),
        ),
      ),
    );
  }
}
