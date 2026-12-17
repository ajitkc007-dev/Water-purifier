import '../entities/app_user.dart';

class AuthException implements Exception {
  const AuthException(this.message);
  final String message;
}

abstract interface class AuthRepository {
  Future<AppUser> login(String email, String password);

  Future<AppUser> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
    String? shopName,
  });

  Future<void> logout();

  Stream<List<AppUser>> watchDealers();

  Future<void> setDealerStatus(String dealerId, DealerStatus status);

  AppUser? findById(String id);
}
