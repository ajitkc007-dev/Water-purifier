import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../../core/widgets/water_background.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';

class ReferralPage extends StatelessWidget {
  const ReferralPage({super.key});

  @override
  Widget build(BuildContext context) {
    final code = context.select<AuthBloc, String>((b) => b.state.user?.referralCode ?? '');
    return Scaffold(
      appBar: AppBar(title: const Text('Refer and earn')),
      body: ContentBox(
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            ClipRRect(
              borderRadius: BorderRadius.circular(28),
              child: WaterBackground(
                child: Padding(
                  padding: const EdgeInsets.all(28),
                  child: Column(
                    children: [
                      const Icon(Icons.card_giftcard, size: 56, color: Colors.white),
                      const SizedBox(height: 8),
                      const Text(
                        'Give ₹200, get ₹200',
                        style: TextStyle(
                          fontFamily: 'Cormorant',
                          fontSize: 30,
                          fontWeight: FontWeight.w700,
                          color: Colors.white,
                        ),
                      ),
                      const SizedBox(height: 16),
                      SelectableText(
                        code,
                        style: const TextStyle(
                          fontSize: 26,
                          letterSpacing: 4,
                          color: Colors.white,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      const SizedBox(height: 40),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            AppButton(
              label: 'Copy code',
              icon: Icons.copy,
              onPressed: () async {
                await Clipboard.setData(ClipboardData(text: code));
                if (context.mounted) showMessage(context, 'Code copied');
              },
            ),
            const SectionHeader('How it works'),
            const ListTile(
              leading: CircleAvatar(child: Text('1')),
              title: Text('Share your code with a friend'),
            ),
            const ListTile(
              leading: CircleAvatar(child: Text('2')),
              title: Text('Friend registers using the code'),
            ),
            const ListTile(
              leading: CircleAvatar(child: Text('3')),
              title: Text('Both get a reward on the first order'),
            ),
          ],
        ),
      ),
    );
  }
}
