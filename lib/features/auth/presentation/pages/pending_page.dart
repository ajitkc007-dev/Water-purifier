import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/content_box.dart';
import '../bloc/auth_bloc.dart';

class PendingPage extends StatelessWidget {
  const PendingPage({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final bloc = context.read<AuthBloc>();
    return Scaffold(
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            child: ContentBox(
              maxWidth: 440,
              child: Padding(
                padding: const EdgeInsets.all(28),
                child: Column(
                  children: [
                    TweenAnimationBuilder<double>(
                      tween: Tween(begin: 0, end: 1),
                      duration: const Duration(seconds: 2),
                      curve: Curves.elasticOut,
                      builder: (_, v, child) => Transform.scale(scale: v, child: child),
                      child: Icon(Icons.hourglass_top_rounded, size: 90, color: theme.colorScheme.primary),
                    ),
                    const SizedBox(height: 20),
                    Text('Approval pending', style: theme.textTheme.headlineMedium),
                    const SizedBox(height: 8),
                    const Text(
                      'The admin is reviewing your dealer request. Wholesale prices unlock after approval.',
                      textAlign: TextAlign.center,
                    ),
                    const SizedBox(height: 28),
                    AppButton(
                      label: 'Approve me (demo only)',
                      onPressed: () => bloc.add(const AuthDemoApprovalRequested()),
                    ),
                    const SizedBox(height: 10),
                    AppButton(
                      label: 'Sign out',
                      outlined: true,
                      onPressed: () => bloc.add(const AuthLogoutRequested()),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
