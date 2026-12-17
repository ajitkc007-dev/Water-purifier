import 'dart:async';

import '../domain/entities/app_user.dart';
import '../domain/repositories/auth_repository.dart';

/// Phase 1 in-memory implementation. Phase 2 swaps in Firebase Auth + Firestore.
class MockAuthRepository implements AuthRepository {
  final _users = <String, (AppUser, String)>{
    'customer@demo.com': (
      const AppUser(
        id: 'c101',
        name: 'Priya Sharma',
        email: 'customer@demo.com',
        phone: '9876543210',
        role: UserRole.customer,
      ),
      '123456',
    ),
    'dealer@demo.com': (
      const AppUser(
        id: 'd201',
        name: 'Karthik Raja',
        email: 'dealer@demo.com',
        phone: '9840012345',
        role: UserRole.dealer,
        dealerStatus: DealerStatus.approved,
        shopName: 'Sri Murugan Traders',
      ),
      '123456',
    ),
    'newdealer@demo.com': (
      const AppUser(
        id: 'd202',
        name: 'Anitha Devi',
        email: 'newdealer@demo.com',
        phone: '9790011223',
        role: UserRole.dealer,
        dealerStatus: DealerStatus.pending,
        shopName: 'Blue Drop Agencies',
      ),
      '123456',
    ),
    'admin@demo.com': (
      const AppUser(
        id: 'a001',
        name: 'Admin',
        email: 'admin@demo.com',
        phone: '9000000000',
        role: UserRole.admin,
      ),
      '123456',
    ),
  };
  final _changes = StreamController<void>.broadcast();
  int _nextId = 300;

  Future<void> _latency() => Future<void>.delayed(const Duration(milliseconds: 700));

  @override
  Future<AppUser> login(String email, String password) async {
    await _latency();
    final record = _users[email];
    if (record == null || record.$2 != password) throw const AuthException('Invalid email or password');
    if (record.$1.dealerStatus == DealerStatus.rejected)
      throw const AuthException('Your dealer request was rejected');
    return record.$1;
  }

  @override
  Future<AppUser> register({
    required String name,
    required String email,
    required String phone,
    required String password,
    required UserRole role,
    String? shopName,
  }) async {
    await _latency();
    if (_users.containsKey(email)) throw const AuthException('This email is already registered');
    final isDealer = role == UserRole.dealer;
    final user = AppUser(
      id: '${isDealer ? 'd' : 'c'}${_nextId++}',
      name: name,
      email: email,
      phone: phone,
      role: role,
      shopName: isDealer ? shopName : null,
      dealerStatus: isDealer ? DealerStatus.pending : null,
    );
    _users[email] = (user, password);
    _changes.add(null);
    return user;
  }

  @override
  Future<void> logout() async {}

  List<AppUser> get _dealers => [
    for (final r in _users.values)
      if (r.$1.isDealer) r.$1,
  ];

  @override
  Stream<List<AppUser>> watchDealers() async* {
    yield _dealers;
    yield* _changes.stream.map((_) => _dealers);
  }

  @override
  Future<void> setDealerStatus(String dealerId, DealerStatus status) async {
    final entry = _users.entries.firstWhere((e) => e.value.$1.id == dealerId);
    _users[entry.key] = (entry.value.$1.copyWith(dealerStatus: status), entry.value.$2);
    _changes.add(null);
  }

  @override
  AppUser? findById(String id) {
    for (final r in _users.values) {
      if (r.$1.id == id) return r.$1;
    }
    return null;
  }
}
