import '../entities/order.dart';
import '../repositories/order_repository.dart';

class WatchOrders {
  const WatchOrders(this._repo);
  final OrderRepository _repo;
  Stream<List<ShopOrder>> call() => _repo.watchOrders();
}

class PlaceOrder {
  const PlaceOrder(this._repo);
  final OrderRepository _repo;
  Future<void> call(ShopOrder order) => _repo.placeOrder(order);
}

class UpdateOrderStatus {
  const UpdateOrderStatus(this._repo);
  final OrderRepository _repo;
  Future<void> call(String id, OrderStatus status) => _repo.updateStatus(id, status);
}
