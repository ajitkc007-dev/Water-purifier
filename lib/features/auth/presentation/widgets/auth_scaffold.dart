import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../../core/widgets/water_background.dart';
import '../bloc/auth_bloc.dart';

/// Shared auth layout: stacked on phones, split screen on wide displays.
class AuthScaffold extends StatelessWidget {
  const AuthScaffold({super.key, required this.title, required this.subtitle, required this.child});

  final String title;
  final String subtitle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    const brand = Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(Icons.water_drop_rounded, size: 56, color: Colors.white),
        Text(
          'AquaFrost',
          style: TextStyle(
            fontFamily: 'Cormorant',
            fontSize: 36,
            fontWeight: FontWeight.w700,
            color: Colors.white,
          ),
        ),
      ],
    );
    final form = SingleChildScrollView(
      padding: const EdgeInsets.all(24),
      child: Center(
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 440),
          child: FadeSlideIn(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(title, style: theme.textTheme.headlineLarge),
                Text(subtitle, style: TextStyle(color: theme.colorScheme.onSurfaceVariant)),
                const SizedBox(height: 22),
                child,
              ],
            ),
          ),
        ),
      ),
    );
    return BlocListener<AuthBloc, AuthState>(
      listenWhen: (a, b) => a.error != b.error && b.error != null,
      listener: (context, state) {
        if (ModalRoute.of(context)?.isCurrent ?? false) showMessage(context, state.error!);
      },
      child: Scaffold(
        body: context.isDesktop
            ? Row(
                children: [
                  const Expanded(
                    child: WaterBackground(child: Center(child: brand)),
                  ),
                  Expanded(
                    child: SafeArea(child: Center(child: form)),
                  ),
                ],
              )
            : Column(
                children: [
                  if (MediaQuery.viewInsetsOf(context).bottom == 0)
                    const SizedBox(
                      height: 180,
                      width: double.infinity,
                      child: WaterBackground(
                        child: SafeArea(
                          child: Center(child: FittedBox(child: brand)),
                        ),
                      ),
                    )
                  else
                    SizedBox(height: MediaQuery.paddingOf(context).top),
                  Expanded(child: form),
                ],
              ),
      ),
    );
  }
}
