import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/content_box.dart';

class OrderSuccessPage extends StatelessWidget {
  const OrderSuccessPage({super.key, required this.orderId});

  final String orderId;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          child: ContentBox(
            maxWidth: 420,
            child: Padding(
              padding: const EdgeInsets.all(28),
              child: Column(
                children: [
                  TweenAnimationBuilder<double>(
                    tween: Tween(begin: 0, end: 1),
                    duration: const Duration(milliseconds: 1200),
                    curve: Curves.elasticOut,
                    builder: (_, v, child) => Transform.scale(scale: v, child: child),
                    child: const CircleAvatar(
                      radius: 60,
                      backgroundColor: AppColors.success,
                      child: Icon(Icons.check_rounded, size: 72, color: Colors.white),
                    ),
                  ),
                  const SizedBox(height: 24),
                  Text('Order placed!', style: Theme.of(context).textTheme.headlineLarge),
                  Text('Order ID: $orderId'),
                  const SizedBox(height: 28),
                  AppButton(
                    label: 'Track order',
                    onPressed: () {
                      final router = GoRouter.of(context)..go('/orders');
                      router.push('/order/$orderId');
                    },
                  ),
                  const SizedBox(height: 10),
                  AppButton(label: 'Back to home', outlined: true, onPressed: () => context.go('/home')),
                ],
              ),
            ),
          ),
        ),
      ),
    ),
  );
}
