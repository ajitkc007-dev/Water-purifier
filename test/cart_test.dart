import 'package:aquafrost/features/cart/presentation/bloc/cart_bloc.dart';
import 'package:aquafrost/features/catalog/data/datasources/seed_products.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('catalog has 50+ products and dealers pay less', () {
    expect(kSeedProducts.length, greaterThanOrEqualTo(50));
    expect(kSeedProducts.every((p) => p.dealerPrice < p.price), isTrue);
  });

  test('adding the same product merges quantities', () async {
    final bloc = CartBloc()
      ..add(CartItemAdded(kSeedProducts.first))
      ..add(CartItemAdded(kSeedProducts.first, 2));
    await Future<void>.delayed(Duration.zero);
    expect(bloc.state.units, 3);
    await bloc.close();
  });
}
