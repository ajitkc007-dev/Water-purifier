import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:latlong2/latlong.dart';

import '../../../auth/domain/entities/app_user.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../../../orders/domain/entities/order.dart';
import '../../../orders/domain/usecases/order_usecases.dart';

enum PaymentMethod {
  upi('UPI'),
  card('Credit / Debit card'),
  netBanking('Net banking'),
  cod('Cash on delivery');

  const PaymentMethod(this.label);
  final String label;
}

class CheckoutState extends Equatable {
  const CheckoutState({
    this.address = '',
    this.location = const LatLng(13.0213, 80.2231),
    this.method = PaymentMethod.upi,
    this.processing = false,
    this.placedOrderId,
  });

  final String address;
  final LatLng location;
  final PaymentMethod method;
  final bool processing;
  final String? placedOrderId;

  CheckoutState copyWith({
    String? address,
    LatLng? location,
    PaymentMethod? method,
    bool? processing,
    String? placedOrderId,
  }) => CheckoutState(
    address: address ?? this.address,
    location: location ?? this.location,
    method: method ?? this.method,
    processing: processing ?? this.processing,
    placedOrderId: placedOrderId ?? this.placedOrderId,
  );

  @override
  List<Object?> get props => [address, location, method, processing, placedOrderId];
}

class CheckoutCubit extends Cubit<CheckoutState> {
  CheckoutCubit(this._placeOrder) : super(const CheckoutState());

  final PlaceOrder _placeOrder;

  void start() => emit(CheckoutState(address: state.address, location: state.location));
  void reset() => emit(const CheckoutState());
  void setAddress(String address) => emit(state.copyWith(address: address));
  void setLocation(LatLng location) => emit(state.copyWith(location: location));
  void setMethod(PaymentMethod method) => emit(state.copyWith(method: method));

  /// Phase 1 simulates the payment. Razorpay test mode replaces the delay in Phase 2.
  Future<void> pay(AppUser user, CartState cart) async {
    if (state.processing || cart.items.isEmpty) return;
    emit(state.copyWith(processing: true));
    await Future<void>.delayed(const Duration(seconds: 2));
    final dealer = user.isDealer;
    final order = ShopOrder(
      id: 'AF${DateTime.now().millisecondsSinceEpoch % 100000000}',
      userId: user.id,
      customerName: user.name,
      isDealer: dealer,
      lines: [
        for (final i in cart.items)
          OrderLine(
            productId: i.product.id,
            name: i.product.name,
            imageUrl: i.product.imageUrl,
            unitPrice: i.product.priceFor(dealer: dealer),
            quantity: i.quantity,
          ),
      ],
      total: cart.total(dealer: dealer),
      address: state.address,
      paymentMethod: state.method.label,
      createdAt: DateTime.now(),
    );
    await _placeOrder(order);
    emit(state.copyWith(processing: false, placedOrderId: order.id));
  }
}
