import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../notifications/presentation/bloc/notifications_cubit.dart';
import '../bloc/checkout_cubit.dart';

class PaymentPage extends StatelessWidget {
  const PaymentPage({super.key});

  static const _icons = {
    PaymentMethod.upi: Icons.qr_code_2,
    PaymentMethod.card: Icons.credit_card,
    PaymentMethod.netBanking: Icons.account_balance_outlined,
    PaymentMethod.cod: Icons.payments_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final checkout = context.watch<CheckoutCubit>().state;
    final cart = context.watch<CartBloc>().state;
    final user = context.select<AuthBloc, bool>((b) => b.state.isDealer);
    final colors = Theme.of(context).colorScheme;
    return BlocListener<CheckoutCubit, CheckoutState>(
      listenWhen: (a, b) => a.placedOrderId != b.placedOrderId && b.placedOrderId != null,
      listener: (context, state) {
        context.read<CartBloc>().add(const CartCleared());
        context.read<NotificationsCubit>().add(
          'Order placed',
          'Your order ${state.placedOrderId} is confirmed.',
        );
        context.go('/success/${state.placedOrderId}');
      },
      child: PopScope(
        canPop: !checkout.processing,
        child: Scaffold(
          appBar: AppBar(title: const Text('Payment')),
          body: ContentBox(
            child: ListView(
              padding: const EdgeInsets.all(16),
              children: [
                Text('Amount to pay', style: TextStyle(color: colors.onSurfaceVariant)),
                Text(inr(cart.total(dealer: user)), style: Theme.of(context).textTheme.displaySmall),
                const Text('Demo payment: no money is charged.'),
                const SizedBox(height: 16),
                for (final m in PaymentMethod.values)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 10),
                    child: Card(
                      child: ListTile(
                        leading: Icon(_icons[m]),
                        title: Text(m.label),
                        trailing: Icon(
                          checkout.method == m ? Icons.radio_button_checked : Icons.radio_button_off,
                          color: colors.primary,
                        ),
                        onTap: checkout.processing ? null : () => context.read<CheckoutCubit>().setMethod(m),
                      ),
                    ),
                  ),
                const SizedBox(height: 12),
                AppButton(
                  label: checkout.method == PaymentMethod.cod ? 'Place order' : 'Pay now',
                  loading: checkout.processing,
                  onPressed: cart.items.isEmpty
                      ? null
                      : () => context.read<CheckoutCubit>().pay(context.read<AuthBloc>().state.user!, cart),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
