import 'package:cross_file/cross_file.dart';
import 'package:notification/applications/data/builders/i_builder/i_notification_data_builder.dart';
import 'package:notification/applications/data/models/notification_image_data.dart';
import 'package:notification/applications/managers/notification_image_manager.dart';
import 'package:reusable_editor/reusable_editor.dart';

class NotificationImageStateManager {
  NotificationImageStateManager({
    required this.notificationImageManager,
    required this.notificationDataBuilder,
  });

  final NotificationImageManager notificationImageManager;
  final INotificationDataBuilder notificationDataBuilder;

  /// Uploads a single image using a method-level ImageFieldCubit
  Future<void> uploadImage({
    required String? notificationId,
    required XFile? pickedFile,
    ImageFieldCubit? cubit,
  }) async {
    if (pickedFile == null) return;

    final imageData = notificationDataBuilder.buildImageData(
      notificationId: notificationId,
      pickedFile: pickedFile,
      onProgress: cubit?.updateUploadProgress,
    );

    if (imageData == null) return;

    cubit?.startUpload();

    try {
      await notificationImageManager.uploadImage(
        notificationImageData: imageData,
        onSuccess: (imgUrl) => cubit?.finishUpload(imageUrl: imgUrl),
        onFailure: (errorMessage) => cubit?.failUpload(error: errorMessage),
      );
    } catch (e) {
      cubit?.failUpload(error: e.toString());
    }
  }

  /// Deletes a single image field reference safely
  Future<void> deleteImage({
    required String? imgUrl,
    ImageFieldCubit? cubit,
  }) async {
    if (imgUrl == null) return;

    cubit?.startDelete();

    try {
      await notificationImageManager.deleteImage(
        imgUrl: imgUrl,
        onSuccess: () => cubit?.finishDelete(),
        onFailure: (errorMessage) => cubit?.failDelete(error: errorMessage),
      );
    } catch (e) {
      cubit?.failDelete(error: e.toString());
    }
  }
}
