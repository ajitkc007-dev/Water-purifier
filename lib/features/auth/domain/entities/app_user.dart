import 'package:equatable/equatable.dart';

enum UserRole { customer, dealer, admin }

enum DealerStatus { pending, approved, rejected }

class AppUser extends Equatable {
  const AppUser({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.role,
    this.dealerStatus,
    this.shopName,
  });

  final String id;
  final String name;
  final String email;
  final String phone;
  final UserRole role;
  final DealerStatus? dealerStatus;
  final String? shopName;

  bool get isDealer => role == UserRole.dealer;
  bool get isApprovedDealer => isDealer && dealerStatus == DealerStatus.approved;
  bool get isPendingDealer => isDealer && dealerStatus != DealerStatus.approved;
  String get referralCode => 'AQUA${id.toUpperCase()}';

  AppUser copyWith({DealerStatus? dealerStatus}) => AppUser(
    id: id,
    name: name,
    email: email,
    phone: phone,
    role: role,
    shopName: shopName,
    dealerStatus: dealerStatus ?? this.dealerStatus,
  );

  @override
  List<Object?> get props => [id, name, email, phone, role, dealerStatus, shopName];
}
