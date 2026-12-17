import '../entities/order.dart';

abstract interface class OrderRepository {
  Stream<List<ShopOrder>> watchOrders();
  Future<void> placeOrder(ShopOrder order);
  Future<void> updateStatus(String orderId, OrderStatus status);
}
