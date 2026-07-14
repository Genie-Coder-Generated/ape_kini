import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:rider/constants/rider_fire_storage_path_const.dart';
import 'package:rider/constants/rider_txt_const.dart';
import 'package:rider/data/data_sources/fire_storage_data_sources/i_data_sources/i_rider_image_service.dart';

class RiderImageServiceFireStorageDataSourceImpl implements IRiderImageService {
  RiderImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadRiderImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath = RiderFireStoragePathConst.riderCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: RiderTxtConst.riderImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'RiderImageServiceFireStorageDataSourceImpl | uploadRiderImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteRiderImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl, successTxt: RiderTxtConst.riderDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'RiderImageServiceFireStorageDataSourceImpl | deleteRiderImage | Error: $e');
      return false;
    }
  }
}
