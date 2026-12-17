import 'package:equatable/equatable.dart';

enum ProductCategory {
  purifier('Purifiers'),
  dispenser('Dispensers'),
  pump('Pumps'),
  filter('Filters'),
  spare('Spares');

  const ProductCategory(this.label);
  final String label;
}

class Product extends Equatable {
  const Product({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.dealerPrice,
    required this.description,
    required this.specs,
    required this.imageUrl,
    required this.rating,
    required this.reviews,
    this.isFeatured = false,
  });

  final String id;
  final String name;
  final ProductCategory category;
  final int price;
  final int dealerPrice;
  final String description;
  final Map<String, String> specs;
  final String imageUrl;
  final double rating;
  final int reviews;
  final bool isFeatured;

  int priceFor({required bool dealer}) => dealer ? dealerPrice : price;

  @override
  List<Object?> get props => [id];
}
