import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/widgets/content_box.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/theme_cubit.dart';

class ProfilePage extends StatelessWidget {
  const ProfilePage({super.key});

  Future<void> _confirmLogout(BuildContext context) async {
    final ok = await showAdaptiveDialog<bool>(
      context: context,
      builder: (context) => AlertDialog.adaptive(
        title: const Text('Sign out?'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context, false), child: const Text('Cancel')),
          TextButton(onPressed: () => Navigator.pop(context, true), child: const Text('Sign out')),
        ],
      ),
    );
    if (ok == true && context.mounted) context.read<AuthBloc>().add(const AuthLogoutRequested());
  }

  @override
  Widget build(BuildContext context) {
    final user = context.watch<AuthBloc>().state.user;
    if (user == null) return const SizedBox.shrink();
    final dark = context.watch<ThemeCubit>().state == ThemeMode.dark;
    Widget tile(IconData icon, String title, String path) => ListTile(
      leading: Icon(icon),
      title: Text(title),
      trailing: const Icon(Icons.chevron_right),
      onTap: () => context.push(path),
    );
    return Scaffold(
      appBar: AppBar(title: const Text('Profile')),
      body: ContentBox(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            CircleAvatar(
              radius: 44,
              child: Text(user.name[0].toUpperCase(), style: const TextStyle(fontSize: 36)),
            ),
            const SizedBox(height: 10),
            Text(user.name, textAlign: TextAlign.center, style: Theme.of(context).textTheme.headlineSmall),
            Text('${user.email}\n${user.phone}', textAlign: TextAlign.center),
            if (user.isDealer)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Center(
                  child: Chip(
                    avatar: const Icon(Icons.verified, size: 18),
                    label: Text('Dealer · ${user.shopName}'),
                  ),
                ),
              ),
            const SizedBox(height: 16),
            Card(
              child: Column(
                children: [
                  tile(Icons.build_outlined, 'My service requests', '/services'),
                  tile(Icons.notifications_outlined, 'Notifications', '/notifications'),
                  tile(Icons.card_giftcard, 'Refer and earn', '/referral'),
                  if (user.isDealer) tile(Icons.inventory_2_outlined, 'Bulk order', '/bulk-order'),
                  SwitchListTile.adaptive(
                    secondary: const Icon(Icons.dark_mode_outlined),
                    title: const Text('Dark mode'),
                    value: dark,
                    onChanged: (_) => context.read<ThemeCubit>().toggle(),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 16),
            OutlinedButton.icon(
              onPressed: () => _confirmLogout(context),
              icon: const Icon(Icons.logout),
              label: const Text('Sign out'),
            ),
          ],
        ),
      ),
    );
  }
}
