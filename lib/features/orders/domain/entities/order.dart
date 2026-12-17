import 'package:equatable/equatable.dart';

enum OrderStatus {
  placed('Placed'),
  confirmed('Confirmed'),
  shipped('Shipped'),
  delivered('Delivered'),
  cancelled('Cancelled');

  const OrderStatus(this.label);
  final String label;
}

class OrderLine extends Equatable {
  const OrderLine({
    required this.productId,
    required this.name,
    required this.imageUrl,
    required this.unitPrice,
    required this.quantity,
  });

  final String productId;
  final String name;
  final String imageUrl;
  final int unitPrice;
  final int quantity;

  int get total => unitPrice * quantity;

  @override
  List<Object?> get props => [productId, unitPrice, quantity];
}

class ShopOrder extends Equatable {
  const ShopOrder({
    required this.id,
    required this.userId,
    required this.customerName,
    required this.isDealer,
    required this.lines,
    required this.total,
    required this.address,
    required this.paymentMethod,
    required this.createdAt,
    this.status = OrderStatus.placed,
  });

  final String id;
  final String userId;
  final String customerName;
  final bool isDealer;
  final List<OrderLine> lines;
  final int total;
  final String address;
  final String paymentMethod;
  final DateTime createdAt;
  final OrderStatus status;

  int get units => lines.fold(0, (sum, l) => sum + l.quantity);

  ShopOrder copyWith({OrderStatus? status}) => ShopOrder(
    id: id,
    userId: userId,
    customerName: customerName,
    isDealer: isDealer,
    lines: lines,
    total: total,
    address: address,
    paymentMethod: paymentMethod,
    createdAt: createdAt,
    status: status ?? this.status,
  );

  @override
  List<Object?> get props => [id, status];
}
