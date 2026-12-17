import 'package:flutter/material.dart';

/// Shows a bundled asset now and a Cloudinary URL once Phase 2 provides one.
class ProductImage extends StatelessWidget {
  const ProductImage(this.url, {super.key, this.size, this.fit = BoxFit.cover});

  final String url;
  final double? size;
  final BoxFit fit;

  @override
  Widget build(BuildContext context) {
    Widget fallback(BuildContext _, Object _, StackTrace? _) =>
        SizedBox.square(dimension: size, child: const Icon(Icons.water_drop_outlined));
    return url.startsWith('http')
        ? Image.network(url, width: size, height: size, fit: fit, errorBuilder: fallback)
        : Image.asset(url, width: size, height: size, fit: fit, errorBuilder: fallback);
  }
}
