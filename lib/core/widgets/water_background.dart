import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../theme/app_colors.dart';

/// Gradient with slowly moving waves, used on splash, auth and hero areas.
class WaterBackground extends StatefulWidget {
  const WaterBackground({super.key, required this.child});

  final Widget child;

  @override
  State<WaterBackground> createState() => _WaterBackgroundState();
}

class _WaterBackgroundState extends State<WaterBackground> with SingleTickerProviderStateMixin {
  late final _controller = AnimationController(vsync: this, duration: const Duration(seconds: 7))..repeat();

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => DecoratedBox(
    decoration: const BoxDecoration(gradient: AppColors.heroGradient),
    child: CustomPaint(painter: _WavePainter(_controller), child: widget.child),
  );
}

class _WavePainter extends CustomPainter {
  _WavePainter(this.animation) : super(repaint: animation);

  final Animation<double> animation;

  @override
  void paint(Canvas canvas, Size size) {
    for (var i = 0; i < 3; i++) {
      final base = size.height * (.72 + i * .07);
      final path = Path()..moveTo(0, size.height);
      for (var x = 0.0; x <= size.width + 8; x += 8) {
        final phase = animation.value * 2 * math.pi + i * 1.8;
        path.lineTo(x, base + math.sin(x / size.width * 2 * math.pi + phase) * 14);
      }
      path
        ..lineTo(size.width, size.height)
        ..close();
      canvas.drawPath(path, Paint()..color = AppColors.icy.withValues(alpha: .10 + i * .04));
    }
  }

  @override
  bool shouldRepaint(_WavePainter old) => false;
}
