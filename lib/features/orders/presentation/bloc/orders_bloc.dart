import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/order.dart';
import '../../domain/usecases/order_usecases.dart';

sealed class OrdersEvent {
  const OrdersEvent();
}

class OrdersSubscribed extends OrdersEvent {
  const OrdersSubscribed();
}

class OrderStatusChanged extends OrdersEvent {
  const OrderStatusChanged(this.orderId, this.status);
  final String orderId;
  final OrderStatus status;
}

class OrdersState extends Equatable {
  const OrdersState({this.loading = true, this.orders = const []});

  final bool loading;
  final List<ShopOrder> orders;

  List<ShopOrder> forUser(String userId) => [
    for (final o in orders)
      if (o.userId == userId) o,
  ];

  ShopOrder? byId(String id) {
    for (final o in orders) {
      if (o.id == id) return o;
    }
    return null;
  }

  @override
  List<Object?> get props => [loading, orders];
}

class OrdersBloc extends Bloc<OrdersEvent, OrdersState> {
  OrdersBloc({required WatchOrders watch, required UpdateOrderStatus updateStatus})
    : super(const OrdersState()) {
    on<OrdersSubscribed>(
      (_, emit) => emit.forEach(watch(), onData: (orders) => OrdersState(loading: false, orders: orders)),
    );
    on<OrderStatusChanged>((e, _) => updateStatus(e.orderId, e.status));
  }
}
