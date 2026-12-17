import 'package:equatable/equatable.dart';

import '../../../catalog/domain/entities/product.dart';

class CartItem extends Equatable {
  const CartItem({required this.product, required this.quantity});

  final Product product;
  final int quantity;

  int totalFor({required bool dealer}) => product.priceFor(dealer: dealer) * quantity;

  @override
  List<Object?> get props => [product, quantity];
}
