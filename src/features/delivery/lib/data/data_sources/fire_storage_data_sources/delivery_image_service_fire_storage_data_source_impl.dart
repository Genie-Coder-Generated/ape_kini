import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery/constants/delivery_fire_storage_path_const.dart';
import 'package:delivery/constants/delivery_txt_const.dart';
import 'package:delivery/data/data_sources/fire_storage_data_sources/i_data_sources/i_delivery_image_service.dart';

class DeliveryImageServiceFireStorageDataSourceImpl
    implements IDeliveryImageService {
  DeliveryImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadDeliveryImage({
    String? fileName,
    required String shopId,
    required String branchId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          DeliveryFireStoragePathConst.deliveryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: DeliveryTxtConst.deliveryImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'DeliveryImageServiceFireStorageDataSourceImpl | uploadDeliveryImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteDeliveryImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: DeliveryTxtConst.deliveryDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'DeliveryImageServiceFireStorageDataSourceImpl | deleteDeliveryImage | Error: $e');
      return false;
    }
  }
}
