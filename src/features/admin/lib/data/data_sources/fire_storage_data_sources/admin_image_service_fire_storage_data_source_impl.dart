import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:admin/constants/admin_fire_storage_path_const.dart';
import 'package:admin/constants/admin_txt_const.dart';
import 'package:admin/data/data_sources/fire_storage_data_sources/i_data_sources/i_admin_image_service.dart';

class AdminImageServiceFireStorageDataSourceImpl implements IAdminImageService {
  AdminImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadAdminImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = AdminFireStoragePathConst.adminCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: AdminTxtConst.adminImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'AdminImageServiceFireStorageDataSourceImpl | uploadAdminImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteAdminImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: AdminTxtConst.adminDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'AdminImageServiceFireStorageDataSourceImpl | deleteAdminImage | Error: $e');
      return false;
    }
  }
}
