import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product_category/constants/product_category_fire_storage_path_const.dart';
import 'package:product_category/constants/product_category_txt_const.dart';
import 'package:product_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_category_image_service.dart';

class ProductCategoryImageServiceFireStorageDataSourceImpl
    implements IProductCategoryImageService {
  ProductCategoryImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadProductCategoryImage({
    String? fileName,
    required String shopCategoryId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ProductCategoryFireStoragePathConst.productCategoryCollection(
        shopCategoryId: shopCategoryId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt:
            ProductCategoryTxtConst.productCategoryImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ProductCategoryImageServiceFireStorageDataSourceImpl | uploadProductCategoryImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteProductCategoryImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt:
              ProductCategoryTxtConst.productCategoryDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ProductCategoryImageServiceFireStorageDataSourceImpl | deleteProductCategoryImage | Error: $e');
      return false;
    }
  }
}
