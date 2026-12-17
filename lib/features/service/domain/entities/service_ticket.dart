import 'package:equatable/equatable.dart';

enum TicketStatus {
  open('Open'),
  assigned('Technician assigned'),
  resolved('Resolved');

  const TicketStatus(this.label);
  final String label;
}

class ServiceTicket extends Equatable {
  const ServiceTicket({
    required this.id,
    required this.userId,
    required this.customerName,
    required this.type,
    required this.product,
    required this.issue,
    required this.date,
    required this.slot,
    required this.address,
    this.status = TicketStatus.open,
  });

  final String id;
  final String userId;
  final String customerName;
  final String type;
  final String product;
  final String issue;
  final DateTime date;
  final String slot;
  final String address;
  final TicketStatus status;

  ServiceTicket copyWith({TicketStatus? status}) => ServiceTicket(
    id: id,
    userId: userId,
    customerName: customerName,
    type: type,
    product: product,
    issue: issue,
    date: date,
    slot: slot,
    address: address,
    status: status ?? this.status,
  );

  @override
  List<Object?> get props => [id, status];
}
