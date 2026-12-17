import 'package:equatable/equatable.dart';

class AppNotification extends Equatable {
  const AppNotification({required this.title, required this.body, required this.time, this.read = false});

  final String title;
  final String body;
  final DateTime time;
  final bool read;

  AppNotification markRead() => AppNotification(title: title, body: body, time: time, read: true);

  @override
  List<Object?> get props => [title, body, time, read];
}
