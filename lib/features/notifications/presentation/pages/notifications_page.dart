import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../bloc/notifications_cubit.dart';

class NotificationsPage extends StatelessWidget {
  const NotificationsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final items = context.watch<NotificationsCubit>().state;
    return Scaffold(
      appBar: AppBar(
        title: const Text('Notifications'),
        actions: [
          TextButton(
            onPressed: context.read<NotificationsCubit>().markAllRead,
            child: const Text('Mark all read'),
          ),
        ],
      ),
      body: ContentBox(
        child: ListView.builder(
          padding: const EdgeInsets.all(16),
          itemCount: items.length,
          itemBuilder: (_, i) {
            final n = items[i];
            return FadeSlideIn(
              index: i,
              child: Padding(
                padding: const EdgeInsets.only(bottom: 10),
                child: Card(
                  child: ListTile(
                    leading: Icon(n.read ? Icons.notifications_none : Icons.notifications_active),
                    title: Text(
                      n.title,
                      style: TextStyle(fontWeight: n.read ? FontWeight.w400 : FontWeight.w700),
                    ),
                    subtitle: Text('${n.body}\n${shortDate(n.time)}'),
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
