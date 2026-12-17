import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../../domain/entities/app_user.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_scaffold.dart';

class RegisterPage extends StatefulWidget {
  const RegisterPage({super.key});

  @override
  State<RegisterPage> createState() => _RegisterPageState();
}

class _RegisterPageState extends State<RegisterPage> {
  final _form = GlobalKey<FormState>();
  final _name = TextEditingController();
  final _email = TextEditingController();
  final _phone = TextEditingController();
  final _password = TextEditingController();
  final _shop = TextEditingController();
  final _referral = TextEditingController();
  UserRole _role = UserRole.customer;

  @override
  void dispose() {
    for (final c in [_name, _email, _phone, _password, _shop, _referral]) {
      c.dispose();
    }
    super.dispose();
  }

  void _submit() {
    if (!_form.currentState!.validate()) return;
    context.read<AuthBloc>().add(
      AuthRegisterRequested(
        name: _name.text,
        email: _email.text,
        phone: _phone.text,
        password: _password.text,
        role: _role,
        shopName: _shop.text,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.select<AuthBloc, bool>((b) => b.state.loading);
    final dealer = _role == UserRole.dealer;
    return AuthScaffold(
      title: 'Create account',
      subtitle: dealer ? 'Dealer accounts need admin approval' : 'Shop for your home or office',
      child: Form(
        key: _form,
        child: Column(
          children: [
            SegmentedButton<UserRole>(
              segments: const [
                ButtonSegment(
                  value: UserRole.customer,
                  label: Text('Customer'),
                  icon: Icon(Icons.person_outline),
                ),
                ButtonSegment(
                  value: UserRole.dealer,
                  label: Text('Dealer'),
                  icon: Icon(Icons.storefront_outlined),
                ),
              ],
              selected: {_role},
              onSelectionChanged: (v) => setState(() => _role = v.first),
            ),
            const SizedBox(height: 18),
            AppTextField(
              controller: _name,
              label: 'Full name',
              icon: Icons.badge_outlined,
              validator: Validators.required,
            ),
            AnimatedSize(
              duration: const Duration(milliseconds: 250),
              child: dealer
                  ? Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: AppTextField(
                        controller: _shop,
                        label: 'Shop name',
                        icon: Icons.store_outlined,
                        validator: Validators.required,
                      ),
                    )
                  : const SizedBox(width: double.infinity),
            ),
            AppTextField(
              controller: _email,
              label: 'Email',
              icon: Icons.mail_outline,
              validator: Validators.email,
              keyboardType: TextInputType.emailAddress,
            ),
            AppTextField(
              controller: _phone,
              label: 'Mobile number',
              icon: Icons.phone_outlined,
              validator: Validators.phone,
              keyboardType: TextInputType.phone,
            ),
            AppTextField(
              controller: _password,
              label: 'Password',
              icon: Icons.lock_outline,
              validator: Validators.password,
              obscure: true,
            ),
            AppTextField(controller: _referral, label: 'Referral code (optional)', icon: Icons.card_giftcard),
            AppButton(label: 'Register', loading: loading, onPressed: _submit),
            TextButton(
              onPressed: () => context.go('/login'),
              child: const Text('Already have an account? Sign in'),
            ),
          ],
        ),
      ),
    );
  }
}
