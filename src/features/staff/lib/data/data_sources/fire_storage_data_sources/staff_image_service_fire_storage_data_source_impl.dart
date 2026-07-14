import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:staff/constants/staff_fire_storage_path_const.dart';
import 'package:staff/constants/staff_txt_const.dart';
import 'package:staff/data/data_sources/fire_storage_data_sources/i_data_sources/i_staff_image_service.dart';

class StaffImageServiceFireStorageDataSourceImpl implements IStaffImageService {
  StaffImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadStaffImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = StaffFireStoragePathConst.staffCollection(
        shopId: shopId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: StaffTxtConst.staffImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'StaffImageServiceFireStorageDataSourceImpl | uploadStaffImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteStaffImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: StaffTxtConst.staffDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'StaffImageServiceFireStorageDataSourceImpl | deleteStaffImage | Error: $e');
      return false;
    }
  }
}
