import 'package:flutter/material.dart';

import 'app/app.dart';
import 'app/di/injector.dart';

/// Mobile entry point (customer and dealer).
void main() {
  configureDependencies();
  runApp(const AquaFrostApp());
}
