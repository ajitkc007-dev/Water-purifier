import 'package:flutter/material.dart';

import 'app/admin_app.dart';
import 'app/di/injector.dart';

/// Web admin entry point: flutter run -d chrome -t lib/main_admin.dart
void main() {
  configureDependencies();
  runApp(const AdminApp());
}
