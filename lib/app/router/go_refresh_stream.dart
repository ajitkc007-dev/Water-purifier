import 'dart:async';

import 'package:flutter/foundation.dart';

/// Re-runs router redirects whenever a BLoC stream emits.
class GoRefreshStream extends ChangeNotifier {
  GoRefreshStream(Stream<dynamic> stream) {
    _sub = stream.listen((_) => notifyListeners());
  }

  late final StreamSubscription<dynamic> _sub;

  @override
  void dispose() {
    _sub.cancel();
    super.dispose();
  }
}
