import 'dart:async';

import '../domain/entities/service_ticket.dart';
import '../domain/repositories/service_repository.dart';

class MockServiceRepository implements ServiceRepository {
  final _tickets = <ServiceTicket>[
    ServiceTicket(
      id: 'SR501',
      userId: 'c101',
      customerName: 'Priya Sharma',
      type: 'Filter replacement',
      product: 'Crystal Flow 8L RO+UV',
      issue: 'Water flow has become slow.',
      date: DateTime.now().add(const Duration(days: 1)),
      slot: '10 AM - 12 PM',
      address: '12, Jones Road, Saidapet, Chennai 600015',
      status: TicketStatus.assigned,
    ),
  ];
  final _controller = StreamController<List<ServiceTicket>>.broadcast();

  void _emit() => _controller.add(List.unmodifiable(_tickets));

  @override
  Stream<List<ServiceTicket>> watchTickets() async* {
    yield List.unmodifiable(_tickets);
    yield* _controller.stream;
  }

  @override
  Future<void> book(ServiceTicket ticket) async {
    _tickets.insert(0, ticket);
    _emit();
  }

  @override
  Future<void> updateStatus(String id, TicketStatus status) async {
    final i = _tickets.indexWhere((t) => t.id == id);
    if (i < 0) return;
    _tickets[i] = _tickets[i].copyWith(status: status);
    _emit();
  }
}
