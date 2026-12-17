import '../entities/app_user.dart';
import '../repositories/auth_repository.dart';

class Login {
  const Login(this._repo);
  final AuthRepository _repo;
  Future<AppUser> call(String email, String password) => _repo.login(email.trim().toLowerCase(), password);
}

class Register {
  const Register(this._repo);
  final AuthRepository _repo;
  Future<AppUser> call({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
    String? shopName,
  }) => _repo.register(
    name: name.trim(),
    email: email.trim().toLowerCase(),
    phone: phone.trim(),
    password: password,
    role: role,
    shopName: shopName?.trim(),
  );
}
