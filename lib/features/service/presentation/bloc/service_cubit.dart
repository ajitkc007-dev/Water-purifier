import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/service_ticket.dart';
import '../../domain/repositories/service_repository.dart';

class ServiceCubit extends Cubit<List<ServiceTicket>> {
  ServiceCubit(this._repo) : super(const []) {
    _sub = _repo.watchTickets().listen(emit);
  }

  final ServiceRepository _repo;
  late final StreamSubscription<List<ServiceTicket>> _sub;

  Future<void> book(ServiceTicket ticket) => _repo.book(ticket);
  Future<void> updateStatus(String id, TicketStatus status) => _repo.updateStatus(id, status);

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
