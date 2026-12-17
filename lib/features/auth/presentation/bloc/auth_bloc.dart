import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_user.dart';
import '../../domain/repositories/auth_repository.dart';
import '../../domain/usecases/auth_usecases.dart';

sealed class AuthEvent {
  const AuthEvent();
}

class AuthStarted extends AuthEvent {
  const AuthStarted();
}

class AuthLoginRequested extends AuthEvent {
  const AuthLoginRequested(this.email, this.password);
  final String email;
  final String password;
}

class AuthRegisterRequested extends AuthEvent {
  const AuthRegisterRequested({
    required this.name,
    required this.email,
    required this.phone,
    required this.password,
    required this.role,
    this.shopName,
  });
  final String name;
  final String email;
  final String phone;
  final String password;
  final UserRole role;
  final String? shopName;
}

class AuthLogoutRequested extends AuthEvent {
  const AuthLogoutRequested();
}

/// Phase 1 only: lets a pending dealer be approved inside the mobile app.
class AuthDemoApprovalRequested extends AuthEvent {
  const AuthDemoApprovalRequested();
}

enum AuthStatus { unknown, unauthenticated, authenticated }

class AuthState extends Equatable {
  const AuthState({this.status = AuthStatus.unknown, this.user, this.loading = false, this.error});

  final AuthStatus status;
  final AppUser? user;
  final bool loading;
  final String? error;

  bool get isDealer => user?.isDealer ?? false;

  @override
  List<Object?> get props => [status, user, loading, error];
}

class AuthBloc extends Bloc<AuthEvent, AuthState> {
  AuthBloc({
    required Login login,
    required Register register,
    required AuthRepository repository,
    required this.allowedRoles,
  }) : super(const AuthState()) {
    on<AuthStarted>((_, emit) => emit(const AuthState(status: AuthStatus.unauthenticated)));
    on<AuthLoginRequested>((e, emit) => _authenticate(emit, () => login(e.email, e.password)));
    on<AuthRegisterRequested>(
      (e, emit) => _authenticate(
        emit,
        () => register(
          name: e.name,
          email: e.email,
          phone: e.phone,
          password: e.password,
          role: e.role,
          shopName: e.shopName,
        ),
      ),
    );
    on<AuthLogoutRequested>((_, emit) async {
      await repository.logout();
      emit(const AuthState(status: AuthStatus.unauthenticated));
    });
    on<AuthDemoApprovalRequested>((_, emit) async {
      final id = state.user!.id;
      await repository.setDealerStatus(id, DealerStatus.approved);
      emit(AuthState(status: AuthStatus.authenticated, user: repository.findById(id)));
    });
  }

  final Set<UserRole> allowedRoles;

  Future<void> _authenticate(Emitter<AuthState> emit, Future<AppUser> Function() action) async {
    if (state.loading) return;
    emit(const AuthState(status: AuthStatus.unauthenticated, loading: true));
    try {
      final user = await action();
      if (!allowedRoles.contains(user.role)) {
        throw AuthException(
          user.role == UserRole.admin ? 'Admins use the web admin panel' : 'This panel is for admins only',
        );
      }
      emit(AuthState(status: AuthStatus.authenticated, user: user));
    } on AuthException catch (e) {
      emit(AuthState(status: AuthStatus.unauthenticated, error: e.message));
    }
  }
}
