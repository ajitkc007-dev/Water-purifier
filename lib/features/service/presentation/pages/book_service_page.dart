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
import '../../domain/entities/service_ticket.dart';
import '../bloc/service_cubit.dart';

class BookServicePage extends StatefulWidget {
  const BookServicePage({super.key});

  @override
  State<BookServicePage> createState() => _BookServicePageState();
}

class _BookServicePageState extends State<BookServicePage> {
  static const _types = ['Filter replacement', 'Repair', 'Installation', 'General service'];
  static const _slots = ['10 AM - 12 PM', '12 PM - 3 PM', '3 PM - 6 PM'];

  final _form = GlobalKey<FormState>();
  final _product = TextEditingController();
  final _issue = TextEditingController();
  final _address = TextEditingController();
  String _type = _types.first;
  String _slot = _slots.first;
  DateTime _date = DateTime.now().add(const Duration(days: 1));

  @override
  void dispose() {
    _product.dispose();
    _issue.dispose();
    _address.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final now = DateTime.now();
    final picked = await showDatePicker(
      context: context,
      initialDate: _date,
      firstDate: now,
      lastDate: now.add(const Duration(days: 30)),
    );
    if (picked != null && mounted) setState(() => _date = picked);
  }

  Future<void> _submit() async {
    if (!_form.currentState!.validate()) return;
    final user = context.read<AuthBloc>().state.user!;
    await context.read<ServiceCubit>().book(
      ServiceTicket(
        id: 'SR${DateTime.now().millisecondsSinceEpoch % 1000000}',
        userId: user.id,
        customerName: user.name,
        type: _type,
        product: _product.text.trim(),
        issue: _issue.text.trim(),
        date: _date,
        slot: _slot,
        address: _address.text.trim(),
      ),
    );
    if (!mounted) return;
    showMessage(context, 'Service booked');
    context.pushReplacement('/services');
  }

  Widget _chips(List<String> values, String selected, ValueChanged<String> onSelected) => Padding(
    padding: const EdgeInsets.only(bottom: 16),
    child: Wrap(
      spacing: 8,
      runSpacing: 8,
      children: [
        for (final v in values)
          ChoiceChip(
            label: Text(v),
            selected: v == selected,
            onSelected: (_) => setState(() => onSelected(v)),
          ),
      ],
    ),
  );

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: const Text('Book service'),
      actions: [TextButton(onPressed: () => context.push('/services'), child: const Text('My requests'))],
    ),
    body: ContentBox(
      child: Form(
        key: _form,
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _chips(_types, _type, (v) => _type = v),
              AppTextField(
                controller: _product,
                label: 'Purifier / product model',
                icon: Icons.water_drop_outlined,
                validator: Validators.required,
              ),
              AppTextField(
                controller: _issue,
                label: 'Describe the issue',
                validator: Validators.required,
                maxLines: 3,
              ),
              AppTextField(
                controller: _address,
                label: 'Address',
                icon: Icons.home_outlined,
                validator: Validators.required,
                maxLines: 2,
              ),
              Card(
                child: ListTile(
                  leading: const Icon(Icons.event_outlined),
                  title: const Text('Preferred date'),
                  subtitle: Text(shortDate(_date)),
                  onTap: _pickDate,
                ),
              ),
              const SizedBox(height: 16),
              _chips(_slots, _slot, (v) => _slot = v),
              AppButton(label: 'Confirm booking', onPressed: _submit),
            ],
          ),
        ),
      ),
    ),
  );
}
