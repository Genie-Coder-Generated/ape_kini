import 'package:cross_file/cross_file.dart';

import 'package:equatable/equatable.dart';
import 'package:notification/domain/entities/notification_entity.dart';

class NotificationImageData extends Equatable {
  final String? notificationId;

  final XFile pickedFile;
  final void Function(double progress)? onProgress;

  const NotificationImageData({
    this.notificationId,
    required this.pickedFile,
    this.onProgress,
  });

  @override
  List<Object?> get props => [notificationId, pickedFile, onProgress];
}
