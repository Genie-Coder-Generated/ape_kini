import 'package:notification/applications/data/models/notification_image_data.dart';
import 'package:notification/constants/notification_txt_const.dart';
import 'package:notification/domain/usecases/delete_notification_image.dart';
import 'package:notification/domain/usecases/upload_notification_image.dart';
import 'package:i_tdd/extensions/either_extentions.dart';
import 'package:i_tdd/i_tdd.dart';

class NotificationImageManager {
  final DeleteNotificationImage deleteNotificationImage;
  final UploadNotificationImage uploadNotificationImage;

  NotificationImageManager({
    required this.uploadNotificationImage,
    required this.deleteNotificationImage,
  });

  /// Upload image with progress callback
  Future<void> uploadImage({
    required NotificationImageData notificationImageData,
    void Function(String imageUrl)? onSuccess,
    void Function(String message)? onFailure,
  }) async {
    final result = await uploadNotificationImage(notificationImageData);

    result.handleReport(
      onSuccess: onSuccess,
      onFailed: onFailure,
      successMsg: NotificationTxtConst.notificationImageUploadedSuccessfully,
    );
  }

  /// Delete image
  Future<void> deleteImage({
    required String imgUrl,
    String? successMsg,
    void Function()? onSuccess,
    void Function(String)? onFailure,
  }) async {
    final result = await deleteNotificationImage(imgUrl);

    result.handleReport(
      onSuccess: (_) => onSuccess?.call(),
      onFailed: onFailure,
      successMsg: successMsg,
    );
  }
}
