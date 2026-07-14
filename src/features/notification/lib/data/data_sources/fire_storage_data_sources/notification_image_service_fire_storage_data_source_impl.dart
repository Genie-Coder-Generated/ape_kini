import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:notification/constants/notification_fire_storage_path_const.dart';
import 'package:notification/constants/notification_txt_const.dart';
import 'package:notification/data/data_sources/fire_storage_data_sources/i_data_sources/i_notification_image_service.dart';

class NotificationImageServiceFireStorageDataSourceImpl
    implements INotificationImageService {
  NotificationImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadNotificationImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          NotificationFireStoragePathConst.notificationCollection(
        userId: userId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: NotificationTxtConst.notificationImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'NotificationImageServiceFireStorageDataSourceImpl | uploadNotificationImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteNotificationImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: NotificationTxtConst.notificationDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'NotificationImageServiceFireStorageDataSourceImpl | deleteNotificationImage | Error: $e');
      return false;
    }
  }
}
