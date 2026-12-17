import 'package:flutter_bloc/flutter_bloc.dart';

import '../../domain/entities/app_notification.dart';

/// Phase 1 keeps notifications in memory. Phase 2 feeds this from FCM.
class NotificationsCubit extends Cubit<List<AppNotification>> {
  NotificationsCubit()
    : super([
        AppNotification(
          title: 'Filter due soon',
          body: 'Book a service to keep your purifier at its best.',
          time: DateTime.now(),
        ),
        AppNotification(
          title: 'Welcome to AquaFrost',
          body: 'Explore purifiers, dispensers and spares.',
          time: DateTime.now(),
        ),
      ]);

  void add(String title, String body) =>
      emit([AppNotification(title: title, body: body, time: DateTime.now()), ...state]);

  void markAllRead() => emit([for (final n in state) n.markRead()]);
}
