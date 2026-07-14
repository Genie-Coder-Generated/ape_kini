import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:re_payment/constants/re_payment_fire_storage_path_const.dart';
import 'package:re_payment/constants/re_payment_txt_const.dart';
import 'package:re_payment/data/data_sources/fire_storage_data_sources/i_data_sources/i_re_payment_image_service.dart';

class RePaymentImageServiceFireStorageDataSourceImpl
    implements IRePaymentImageService {
  RePaymentImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadRePaymentImage({
    String? fileName,
    required String shopId,
    required String customerId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          RePaymentFireStoragePathConst.rePaymentCollection(
        shopId: shopId,
        customerId: customerId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: RePaymentTxtConst.rePaymentImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'RePaymentImageServiceFireStorageDataSourceImpl | uploadRePaymentImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteRePaymentImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: RePaymentTxtConst.rePaymentDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'RePaymentImageServiceFireStorageDataSourceImpl | deleteRePaymentImage | Error: $e');
      return false;
    }
  }
}
