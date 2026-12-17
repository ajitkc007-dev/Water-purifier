import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../bloc/checkout_cubit.dart';

class CheckoutPage extends StatefulWidget {
  const CheckoutPage({super.key});

  @override
  State<CheckoutPage> createState() => _CheckoutPageState();
}

class _CheckoutPageState extends State<CheckoutPage> {
  final _form = GlobalKey<FormState>();
  late final _address = TextEditingController(text: context.read<CheckoutCubit>().state.address);

  @override
  void dispose() {
    _address.dispose();
    super.dispose();
  }

  void _continue() {
    if (!_form.currentState!.validate()) return;
    context.read<CheckoutCubit>().setAddress(_address.text.trim());
    context.push('/payment');
  }

  @override
  Widget build(BuildContext context) {
    final cart = context.watch<CartBloc>().state;
    final dealer = context.select<AuthBloc, bool>((b) => b.state.isDealer);
    final location = context.select<CheckoutCubit, String>(
      (c) =>
          '${c.state.location.latitude.toStringAsFixed(5)}, ${c.state.location.longitude.toStringAsFixed(5)}',
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Checkout')),
      body: ContentBox(
        child: Form(
          key: _form,
          child: ListView(
            padding: const EdgeInsets.all(16),
            children: [
              AppTextField(
                controller: _address,
                label: 'Delivery address (door, street, area)',
                icon: Icons.home_outlined,
                validator: Validators.required,
                maxLines: 3,
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.location_on_outlined),
                  title: const Text('Pin location on map'),
                  subtitle: Text(location),
                  trailing: const Icon(Icons.chevron_right),
                  onTap: () => context.push('/map'),
                ),
              ),
              const SizedBox(height: 16),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    children: [
                      for (final i in cart.items)
                        SummaryRow('${i.product.name} × ${i.quantity}', inr(i.totalFor(dealer: dealer))),
                      SummaryRow('Delivery', inr(cart.delivery(dealer: dealer))),
                      const Divider(),
                      SummaryRow('To pay', inr(cart.total(dealer: dealer)), bold: true),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 16),
              AppButton(label: 'Continue to payment', onPressed: _continue),
            ],
          ),
        ),
      ),
    );
  }
}
