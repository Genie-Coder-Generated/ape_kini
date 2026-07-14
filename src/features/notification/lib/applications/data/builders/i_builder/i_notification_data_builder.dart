import 'package:cross_file/cross_file.dart';
import 'package:notification/applications/data/models/notification_delete_image.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';

import 'package:notification/applications/data/models/notification_delete_data.dart';
import 'package:notification/applications/data/models/notification_form_data.dart';
import 'package:notification/domain/entities/notification_entity.dart';

abstract class INotificationDataBuilder {
  /// Builds form data for saving or updating
  NotificationFormData? buildFormData({
    required NotificationEntity? notificationEntity,
    XFile? pickedFile,
  });

  /// Builds delete request data
  NotificationDeleteData? buildDeleteData({
    required String? notificationId,
    String? imgUrl,
  });

  /// Builds image upload request data
  NotificationImageData? buildImageData({
    required String? notificationId,
    required XFile? pickedFile,
    void Function(double progress)? onProgress,
  });

  /// Builds image delete request data
  NotificationDeleteImage? buildDeleteImage({
    required String? notificationId,
    String? imgUrl,
  });
}
