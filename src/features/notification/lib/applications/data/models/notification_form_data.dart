import 'package:equatable/equatable.dart';
import 'package:notification/domain/entities/notification_entity.dart';

import 'package:cross_file/cross_file.dart';

class NotificationFormData extends Equatable {
  final NotificationEntity notificationEntity;

  final XFile? pickedFile;

  const NotificationFormData({
    required this.notificationEntity,
    this.pickedFile,
  });

  @override
  List<Object?> get props => [notificationEntity, pickedFile];
}
