import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:product_sub_category/constants/product_sub_category_fire_storage_path_const.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';
import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_sub_category_image_service.dart';

class ProductSubCategoryImageServiceFireStorageDataSourceImpl
    implements IProductSubCategoryImageService {
  ProductSubCategoryImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadProductSubCategoryImage({
    String? fileName,
    required String shopCategoryId,
    required String productCategoryId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ProductSubCategoryFireStoragePathConst.productSubCategoryCollection(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt:
            ProductSubCategoryTxtConst.productSubCategoryImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ProductSubCategoryImageServiceFireStorageDataSourceImpl | uploadProductSubCategoryImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteProductSubCategoryImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt:
              ProductSubCategoryTxtConst.productSubCategoryDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryImageServiceFireStorageDataSourceImpl | deleteProductSubCategoryImage | Error: $e');
      return false;
    }
  }
}
