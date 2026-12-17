import 'dart:async';

import '../../catalog/data/datasources/seed_products.dart';
import '../domain/entities/order.dart';
import '../domain/repositories/order_repository.dart';

class MockOrderRepository implements OrderRepository {
  MockOrderRepository() {
    _orders.addAll([
      _sample('AF10241', 'c101', 'Priya Sharma', false, 1, 1, OrderStatus.shipped, 1),
      _sample('AF10236', 'c101', 'Priya Sharma', false, 33, 2, OrderStatus.delivered, 12),
      _sample('AF10230', 'd201', 'Karthik Raja', true, 25, 15, OrderStatus.confirmed, 3),
    ]);
  }

  final _orders = <ShopOrder>[];
  final _controller = StreamController<List<ShopOrder>>.broadcast();

  ShopOrder _sample(
    String id,
    String uid,
    String name,
    bool dealer,
    int index,
    int qty,
    OrderStatus status,
    int daysAgo,
  ) {
    final p = kSeedProducts[index];
    final price = p.priceFor(dealer: dealer);
    return ShopOrder(
      id: id,
      userId: uid,
      customerName: name,
      isDealer: dealer,
      lines: [
        OrderLine(productId: p.id, name: p.name, imageUrl: p.imageUrl, unitPrice: price, quantity: qty),
      ],
      total: price * qty,
      address: '12, Jones Road, Saidapet, Chennai 600015',
      paymentMethod: 'UPI',
      createdAt: DateTime.now().subtract(Duration(days: daysAgo)),
      status: status,
    );
  }

  void _emit() => _controller.add(List.unmodifiable(_orders));

  @override
  Stream<List<ShopOrder>> watchOrders() async* {
    yield List.unmodifiable(_orders);
    yield* _controller.stream;
  }

  @override
  Future<void> placeOrder(ShopOrder order) async {
    _orders.insert(0, order);
    _emit();
  }

  @override
  Future<void> updateStatus(String orderId, OrderStatus status) async {
    final i = _orders.indexWhere((o) => o.id == orderId);
    if (i < 0) return;
    _orders[i] = _orders[i].copyWith(status: status);
    _emit();
  }
}
