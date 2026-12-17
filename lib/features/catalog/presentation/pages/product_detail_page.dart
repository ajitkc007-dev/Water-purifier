import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/utils/responsive.dart';
import '../../../../core/widgets/app_button.dart';
import '../../../../core/widgets/common.dart';
import '../../../../core/widgets/content_box.dart';
import '../../../../core/widgets/fade_slide_in.dart';
import '../../../cart/presentation/bloc/cart_bloc.dart';
import '../bloc/catalog_bloc.dart';
import '../widgets/price_tag.dart';
import '../widgets/product_image.dart';

class ProductDetailPage extends StatefulWidget {
  const ProductDetailPage({super.key, required this.productId, this.heroTag});

  final String productId;
  final String? heroTag;

  @override
  State<ProductDetailPage> createState() => _ProductDetailPageState();
}

class _ProductDetailPageState extends State<ProductDetailPage> {
  int _qty = 1;

  void _zoom(String url) => showDialog<void>(
    context: context,
    useSafeArea: false,
    builder: (context) => Dialog.fullscreen(
      backgroundColor: Colors.black,
      child: Stack(
        children: [
          Positioned.fill(
            child: InteractiveViewer(minScale: 1, maxScale: 5, child: ProductImage(url, fit: BoxFit.contain)),
          ),
          SafeArea(
            child: IconButton.filled(onPressed: () => Navigator.pop(context), icon: const Icon(Icons.close)),
          ),
        ],
      ),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final product = context.watch<CatalogBloc>().state.byId(widget.productId);
    if (product == null) {
      return Scaffold(
        appBar: AppBar(),
        body: const Center(child: CircularProgressIndicator()),
      );
    }
    final theme = Theme.of(context);
    final image = GestureDetector(
      onTap: () => _zoom(product.imageUrl),
      child: Stack(
        alignment: Alignment.bottomRight,
        children: [
          AspectRatio(
            aspectRatio: 1,
            child: Hero(tag: widget.heroTag ?? product.id, child: ProductImage(product.imageUrl)),
          ),
          const Padding(
            padding: EdgeInsets.all(12),
            child: CircleAvatar(child: Icon(Icons.zoom_in)),
          ),
        ],
      ),
    );
    final info = FadeSlideIn(
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(product.name, style: theme.textTheme.headlineMedium),
            const SizedBox(height: 6),
            Row(
              children: [
                const Icon(Icons.star_rounded, color: Colors.amber),
                Text(' ${product.rating}  (${product.reviews} reviews)'),
              ],
            ),
            const SizedBox(height: 10),
            PriceTag(product, large: true),
            const SizedBox(height: 14),
            Text(product.description),
            const SizedBox(height: 18),
            Text('Specifications', style: theme.textTheme.titleLarge),
            for (final e in product.specs.entries) SummaryRow(e.key, e.value),
          ],
        ),
      ),
    );
    return Scaffold(
      appBar: AppBar(title: Text(product.category.label)),
      body: ContentBox(
        maxWidth: 1000,
        child: SingleChildScrollView(
          child: context.screenWidth >= 700
              ? Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Padding(padding: const EdgeInsets.all(16), child: image),
                    ),
                    Expanded(child: info),
                  ],
                )
              : Column(children: [image, info]),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Row(
            children: [
              QuantityStepper(value: _qty, onChanged: (v) => setState(() => _qty = v)),
              const SizedBox(width: 12),
              Expanded(
                child: AppButton(
                  label: 'Add to cart',
                  icon: Icons.add_shopping_cart,
                  onPressed: () {
                    context.read<CartBloc>().add(CartItemAdded(product, _qty));
                    final router = GoRouter.of(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Added to cart'),
                        persist: false,
                        action: SnackBarAction(label: 'View cart', onPressed: () => router.go('/cart')),
                      ),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
