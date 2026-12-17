import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../catalog/presentation/widgets/price_tag.dart';
import '../../../catalog/presentation/widgets/product_image.dart';
import '../../../checkout/presentation/bloc/checkout_cubit.dart';
import '../bloc/cart_bloc.dart';

class CartPage extends StatelessWidget {
  const CartPage({super.key});

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartBloc>().state;
    final dealer = context.select<AuthBloc, bool>((b) => b.state.isDealer);
    final shortBy = dealer ? CartState.dealerMinimumUnits - cart.units : 0;
    return Scaffold(
      appBar: AppBar(title: Text(dealer ? 'Bulk cart' : 'My cart')),
      body: cart.items.isEmpty
          ? EmptyState(
              icon: Icons.shopping_cart_outlined,
              title: 'Your cart is empty',
              actionLabel: 'Start shopping',
              onAction: () => context.go('/shop'),
            )
          : ContentBox(
              child: ListView(
                padding: const EdgeInsets.all(16),
                children: [
                  for (final item in cart.items)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Dismissible(
                        key: ValueKey(item.product.id),
                        direction: DismissDirection.endToStart,
                        onDismissed: (_) =>
                            context.read<CartBloc>().add(CartQuantityChanged(item.product.id, 0)),
                        background: const Align(
                          alignment: Alignment.centerRight,
                          child: Icon(Icons.delete_outline),
                        ),
                        child: Card(
                          child: Padding(
                            padding: const EdgeInsets.all(10),
                            child: Row(
                              children: [
                                ClipRRect(
                                  borderRadius: BorderRadius.circular(14),
                                  child: ProductImage(item.product.imageUrl, size: 84),
                                ),
                                const SizedBox(width: 12),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(item.product.name, maxLines: 2, overflow: TextOverflow.ellipsis),
                                      PriceTag(item.product),
                                      QuantityStepper(
                                        value: item.quantity,
                                        min: 0,
                                        onChanged: (v) => context.read<CartBloc>().add(
                                          CartQuantityChanged(item.product.id, v),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                  Card(
                    child: Padding(
                      padding: const EdgeInsets.all(16),
                      child: Column(
                        children: [
                          SummaryRow('Subtotal (${cart.units} items)', inr(cart.subtotal(dealer: dealer))),
                          SummaryRow(
                            'Delivery',
                            cart.delivery(dealer: dealer) == 0 ? 'Free' : inr(cart.delivery(dealer: dealer)),
                          ),
                          const Divider(),
                          SummaryRow('Total', inr(cart.total(dealer: dealer)), bold: true),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppButton(
                    label: shortBy > 0 ? 'Add $shortBy more for a bulk order' : 'Proceed to checkout',
                    onPressed: shortBy > 0
                        ? null
                        : () {
                            context.read<CheckoutCubit>().start();
                            context.push('/checkout');
                          },
                  ),
                ],
              ),
            ),
    );
  }
}
