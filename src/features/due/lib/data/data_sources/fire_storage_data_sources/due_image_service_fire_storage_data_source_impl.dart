import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:due/constants/due_fire_storage_path_const.dart';
import 'package:due/constants/due_txt_const.dart';
import 'package:due/data/data_sources/fire_storage_data_sources/i_data_sources/i_due_image_service.dart';

class DueImageServiceFireStorageDataSourceImpl implements IDueImageService {
  DueImageServiceFireStorageDataSourceImpl({required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadDueImage({
    String? fileName,
    required String shopId,
    required String customerId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = DueFireStoragePathConst.dueCollection(
        shopId: shopId,
        customerId: customerId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: DueTxtConst.dueImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'DueImageServiceFireStorageDataSourceImpl | uploadDueImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteDueImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: DueTxtConst.dueDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'DueImageServiceFireStorageDataSourceImpl | deleteDueImage | Error: $e');
      return false;
    }
  }
}
