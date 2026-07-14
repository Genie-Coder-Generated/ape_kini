import 'package:equatable/equatable.dart';

class NotificationQuery extends Equatable {
  final String? notificationId;

  const NotificationQuery({
    this.notificationId,
  });

  @override
  List<Object?> get props => [
        notificationId,
      ];
}
