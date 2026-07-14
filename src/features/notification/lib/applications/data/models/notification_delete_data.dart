import 'package:equatable/equatable.dart';

class NotificationDeleteData extends Equatable {
  final String notificationId;

  final String? imgUrl;

  const NotificationDeleteData({required this.notificationId, this.imgUrl});

  @override
  List<Object?> get props => [notificationId, imgUrl];
}
