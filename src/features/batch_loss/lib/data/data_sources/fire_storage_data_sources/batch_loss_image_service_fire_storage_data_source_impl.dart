import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:batch_loss/constants/batch_loss_fire_storage_path_const.dart';
import 'package:batch_loss/constants/batch_loss_txt_const.dart';
import 'package:batch_loss/data/data_sources/fire_storage_data_sources/i_data_sources/i_batch_loss_image_service.dart';

class BatchLossImageServiceFireStorageDataSourceImpl
    implements IBatchLossImageService {
  BatchLossImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadBatchLossImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          BatchLossFireStoragePathConst.batchLossCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: BatchLossTxtConst.batchLossImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'BatchLossImageServiceFireStorageDataSourceImpl | uploadBatchLossImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteBatchLossImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: BatchLossTxtConst.batchLossDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'BatchLossImageServiceFireStorageDataSourceImpl | deleteBatchLossImage | Error: $e');
      return false;
    }
  }
}
