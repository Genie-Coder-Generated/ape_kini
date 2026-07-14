import 'package:equatable/equatable.dart';

class NotificationDeleteImage extends Equatable {
  final String? notificationId;

  final String? imgUrl;

  const NotificationDeleteImage({this.notificationId, this.imgUrl});

  @override
  List<Object?> get props => [notificationId, imgUrl];
}
