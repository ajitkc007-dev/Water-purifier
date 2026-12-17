import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/formatters.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../auth/presentation/bloc/auth_bloc.dart';
import '../bloc/service_cubit.dart';
import '../widgets/ticket_status_chip.dart';

class ServicesPage extends StatelessWidget {
  const ServicesPage({super.key});

  @override
  Widget build(BuildContext context) {
    final userId = context.select<AuthBloc, String>((b) => b.state.user?.id ?? '');
    final tickets = context.watch<ServiceCubit>().state.where((t) => t.userId == userId).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('My service requests')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: () => context.push('/book-service'),
        icon: const Icon(Icons.add),
        label: const Text('Book service'),
      ),
      body: tickets.isEmpty
          ? const EmptyState(icon: Icons.build_outlined, title: 'No service requests')
          : ContentBox(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
                children: [
                  for (final t in tickets)
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Card(
                        child: Padding(
                          padding: const EdgeInsets.all(16),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text('${t.id} · ${t.type}', style: Theme.of(context).textTheme.titleMedium),
                              const SizedBox(height: 6),
                              TicketStatusChip(t.status),
                              const SizedBox(height: 8),
                              Text('${t.product}\n${shortDate(t.date)}, ${t.slot}\n${t.issue}'),
                            ],
                          ),
                        ),
                      ),
                    ),
                ],
              ),
            ),
    );
  }
}
