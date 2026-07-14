import 'package:cross_file/cross_file.dart';
import 'package:notification/applications/data/models/notification_delete_image.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';

import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/domain/entities/notification_entity.dart';

import 'i_builder/i_notification_data_builder.dart';

class NotificationDataBuilder implements INotificationDataBuilder {
  const NotificationDataBuilder();

  @override
  NotificationFormData? buildFormData({
    required NotificationEntity? notificationEntity,
    XFile? pickedFile,
  }) {
    if (notificationEntity == null) {
      return null;
    }

    return NotificationFormData(
      notificationEntity: notificationEntity,
      pickedFile: pickedFile,
    );
  }

  @override
  NotificationDeleteData? buildDeleteData({
    required String? notificationId,
    String? imgUrl,
  }) {
    if (notificationId == null) {
      return null;
    }

    return NotificationDeleteData(
      notificationId: notificationId,
      imgUrl: imgUrl,
    );
  }

  @override
  NotificationImageData? buildImageData({
    required String? notificationId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  }) {
    if (notificationId == null || pickedFile == null) {
      return null;
    }

    return NotificationImageData(
      notificationId: notificationId,
      pickedFile: pickedFile,
      onProgress: onProgress,
    );
  }

  @override
  NotificationDeleteImage? buildDeleteImage({
    required String? notificationId,
    String? imgUrl,
  }) {
    if (notificationId == null) {
      return null;
    }

    return NotificationDeleteImage(
      notificationId: notificationId,
      imgUrl: imgUrl,
    );
  }
}
