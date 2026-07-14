import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product/constants/product_fire_storage_path_const.dart';
import 'package:product/constants/product_txt_const.dart';
import 'package:product/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_image_service.dart';

class ProductImageServiceFireStorageDataSourceImpl
    implements IProductImageService {
  ProductImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadProductImage({
    String? fileName,
    required String shopId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ProductFireStoragePathConst.productCollection(
        shopId: shopId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: ProductTxtConst.productImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ProductImageServiceFireStorageDataSourceImpl | uploadProductImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteProductImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: ProductTxtConst.productDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ProductImageServiceFireStorageDataSourceImpl | deleteProductImage | Error: $e');
      return false;
    }
  }
}
