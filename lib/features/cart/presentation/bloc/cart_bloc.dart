import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../catalog/domain/entities/product.dart';
import '../../domain/entities/cart_item.dart';

sealed class CartEvent {
  const CartEvent();
}

class CartItemAdded extends CartEvent {
  const CartItemAdded(this.product, [this.quantity = 1]);
  final Product product;
  final int quantity;
}

/// A quantity of zero removes the item.
class CartQuantityChanged extends CartEvent {
  const CartQuantityChanged(this.productId, this.quantity);
  final String productId;
  final int quantity;
}

class CartCleared extends CartEvent {
  const CartCleared();
}

class CartState extends Equatable {
  const CartState([this.items = const []]);

  static const dealerMinimumUnits = 5;
  static const freeDeliveryAbove = 999;
  static const deliveryCharge = 79;

  final List<CartItem> items;

  int get units => items.fold(0, (sum, i) => sum + i.quantity);
  int subtotal({required bool dealer}) => items.fold(0, (sum, i) => sum + i.totalFor(dealer: dealer));
  int delivery({required bool dealer}) => subtotal(dealer: dealer) >= freeDeliveryAbove ? 0 : deliveryCharge;
  int total({required bool dealer}) => subtotal(dealer: dealer) + delivery(dealer: dealer);

  @override
  List<Object?> get props => [items];
}

class CartBloc extends Bloc<CartEvent, CartState> {
  CartBloc() : super(const CartState()) {
    on<CartItemAdded>((e, emit) {
      final items = [...state.items];
      final i = items.indexWhere((x) => x.product.id == e.product.id);
      if (i < 0) {
        items.add(CartItem(product: e.product, quantity: e.quantity));
      } else {
        items[i] = CartItem(product: e.product, quantity: items[i].quantity + e.quantity);
      }
      emit(CartState(items));
    });
    on<CartQuantityChanged>((e, emit) {
      emit(
        CartState([
          for (final item in state.items)
            if (item.product.id != e.productId)
              item
            else if (e.quantity > 0)
              CartItem(product: item.product, quantity: e.quantity),
        ]),
      );
    });
    on<CartCleared>((_, emit) => emit(const CartState()));
  }
}
