import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:customer/constants/customer_fire_storage_path_const.dart';
import 'package:customer/constants/customer_txt_const.dart';
import 'package:customer/data/data_sources/fire_storage_data_sources/i_data_sources/i_customer_image_service.dart';

class CustomerImageServiceFireStorageDataSourceImpl
    implements ICustomerImageService {
  CustomerImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadCustomerImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          CustomerFireStoragePathConst.customerCollection(
        shopId: shopId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: CustomerTxtConst.customerImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'CustomerImageServiceFireStorageDataSourceImpl | uploadCustomerImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteCustomerImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: CustomerTxtConst.customerDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'CustomerImageServiceFireStorageDataSourceImpl | deleteCustomerImage | Error: $e');
      return false;
    }
  }
}
