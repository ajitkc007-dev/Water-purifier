import 'package:flutter/widgets.dart';

abstract final class Breakpoints {
  static const tablet = 600.0;
  static const desktop = 1000.0;
}

extension ResponsiveContext on BuildContext {
  double get screenWidth => MediaQuery.sizeOf(this).width;
  bool get isMobile => screenWidth < Breakpoints.tablet;
  bool get isDesktop => screenWidth >= Breakpoints.desktop;
}

/// Grid column count based on the width actually available.
int gridColumns(double width) => (width / 210).floor().clamp(2, 5);
