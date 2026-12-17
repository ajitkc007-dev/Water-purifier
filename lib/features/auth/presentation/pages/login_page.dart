import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/validators.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/app_text_field.dart';
import '../bloc/auth_bloc.dart';
import '../widgets/auth_scaffold.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key, this.admin = false});

  final bool admin;

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _form = GlobalKey<FormState>();
  final _email = TextEditingController();
  final _password = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    _password.dispose();
    super.dispose();
  }

  void _submit() {
    if (_form.currentState!.validate()) {
      context.read<AuthBloc>().add(AuthLoginRequested(_email.text, _password.text));
    }
  }

  void _fill(String email) {
    _email.text = email;
    _password.text = '123456';
  }

  @override
  Widget build(BuildContext context) {
    final loading = context.select<AuthBloc, bool>((b) => b.state.loading);
    final demos = widget.admin
        ? const [('Admin', 'admin@demo.com')]
        : const [
            ('Customer', 'customer@demo.com'),
            ('Dealer', 'dealer@demo.com'),
            ('Pending dealer', 'newdealer@demo.com'),
          ];
    return AuthScaffold(
      title: widget.admin ? 'Admin panel' : 'Welcome back',
      subtitle: 'Sign in to continue',
      child: Form(
        key: _form,
        child: Column(
          children: [
            AppTextField(
              controller: _email,
              label: 'Email',
              icon: Icons.mail_outline,
              validator: Validators.email,
              keyboardType: TextInputType.emailAddress,
            ),
            AppTextField(
              controller: _password,
              label: 'Password',
              icon: Icons.lock_outline,
              validator: Validators.password,
              obscure: true,
            ),
            const SizedBox(height: 6),
            AppButton(label: 'Sign in', loading: loading, onPressed: _submit),
            if (!widget.admin)
              TextButton(
                onPressed: () => context.push('/register'),
                child: const Text('New here? Create an account'),
              ),
            const SizedBox(height: 16),
            const Text('Demo accounts (tap to fill)'),
            const SizedBox(height: 8),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final (label, email) in demos)
                  ActionChip(label: Text(label), onPressed: () => _fill(email)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
