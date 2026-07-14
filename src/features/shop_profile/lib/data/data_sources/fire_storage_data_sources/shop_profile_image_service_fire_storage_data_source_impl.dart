import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_profile/constants/shop_profile_fire_storage_path_const.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'package:shop_profile/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_profile_image_service.dart';

class ShopProfileImageServiceFireStorageDataSourceImpl
    implements IShopProfileImageService {
  ShopProfileImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadShopProfileImage({
    String? fileName,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          ShopProfileFireStoragePathConst.shopProfileCollection;

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: ShopProfileTxtConst.shopProfileImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'ShopProfileImageServiceFireStorageDataSourceImpl | uploadShopProfileImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteShopProfileImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: ShopProfileTxtConst.shopProfileDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'ShopProfileImageServiceFireStorageDataSourceImpl | deleteShopProfileImage | Error: $e');
      return false;
    }
  }
}
