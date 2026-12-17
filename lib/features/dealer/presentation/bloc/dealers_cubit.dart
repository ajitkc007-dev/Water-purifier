import 'dart:async';

import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../auth/domain/entities/app_user.dart';
import '../../../auth/domain/repositories/auth_repository.dart';

class DealersCubit extends Cubit<List<AppUser>> {
  DealersCubit(this._repo) : super(const []) {
    _sub = _repo.watchDealers().listen(emit);
  }

  final AuthRepository _repo;
  late final StreamSubscription<List<AppUser>> _sub;

  Future<void> setStatus(String id, DealerStatus status) => _repo.setDealerStatus(id, status);

  @override
  Future<void> close() async {
    await _sub.cancel();
    return super.close();
  }
}
