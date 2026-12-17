import 'package:flutter/material.dart';

/// Lightweight loading placeholder.
class ShimmerBox extends StatefulWidget {
  const ShimmerBox({super.key, this.height, this.width, this.radius = 20});

  final double? height;
  final double? width;
  final double radius;

  @override
  State<ShimmerBox> createState() => _ShimmerBoxState();
}

class _ShimmerBoxState extends State<ShimmerBox> with SingleTickerProviderStateMixin {
  late final _c = AnimationController(vsync: this, duration: const Duration(milliseconds: 1100))..repeat();

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final s = Theme.of(context).colorScheme;
    return AnimatedBuilder(
      animation: _c,
      builder: (_, _) => Container(
        height: widget.height,
        width: widget.width,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(widget.radius),
          gradient: LinearGradient(
            begin: Alignment(-3 + 6 * _c.value, 0),
            end: Alignment(-1 + 6 * _c.value, 0),
            colors: [s.surfaceContainer, s.outlineVariant, s.surfaceContainer],
          ),
        ),
      ),
    );
  }
}
