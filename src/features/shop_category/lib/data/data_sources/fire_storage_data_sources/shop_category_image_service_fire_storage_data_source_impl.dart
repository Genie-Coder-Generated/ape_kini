import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/constants/shop_category_fire_storage_path_const.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'package:shop_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_category_image_service.dart';

class ShopCategoryImageServiceFireStorageDataSourceImpl
    implements IShopCategoryImageService {
  ShopCategoryImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadShopCategoryImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ShopCategoryFireStoragePathConst.shopCategoryCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: ShopCategoryTxtConst.shopCategoryImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ShopCategoryImageServiceFireStorageDataSourceImpl | uploadShopCategoryImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteShopCategoryImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: ShopCategoryTxtConst.shopCategoryDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ShopCategoryImageServiceFireStorageDataSourceImpl | deleteShopCategoryImage | Error: $e');
      return false;
    }
  }
}
