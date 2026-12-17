import '../entities/service_ticket.dart';

abstract interface class ServiceRepository {
  Stream<List<ServiceTicket>> watchTickets();
  Future<void> book(ServiceTicket ticket);
  Future<void> updateStatus(String id, TicketStatus status);
}
