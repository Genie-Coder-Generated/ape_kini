import 'package:cross_file/cross_file.dart';

import 'package:fire_storage_impl/fire_storage_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/constants/favourite_shop_fire_storage_path_const.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/i_data_sources/i_favourite_shop_image_service.dart';

class FavouriteShopImageServiceFireStorageDataSourceImpl
    implements IFavouriteShopImageService {
  FavouriteShopImageServiceFireStorageDataSourceImpl(
      {required this.iFireStorageService});

  final IFireStorageService iFireStorageService;

  @override
  Future<String?> uploadFavouriteShopImage({
    String? fileName,
    required String userId,
    required XFile pickedFile,
    ProgressCallback? onProgress,
  }) async {
    try {
      final String collectionPath =
          FavouriteShopFireStoragePathConst.favouriteShopCollection(
        userId: userId,
      );

      return await iFireStorageService.uploadFile(
        file: pickedFile,
        fileName: fileName,
        collectionPath: collectionPath,
        uploadingToastTxt: FavouriteShopTxtConst.favouriteShopImageUploading,
        onProgress: onProgress,
      );
    } catch (e) {
      debugPrint(
          'FavouriteShopImageServiceFireStorageDataSourceImpl | uploadFavouriteShopImage | Error: $e');
      return null;
    }
  }

  @override
  Future<bool> deleteFavouriteShopImage({required String imgUrl}) async {
    try {
      return await iFireStorageService.deleteFile(
          fileUrl: imgUrl,
          successTxt: FavouriteShopTxtConst.favouriteShopDeletedSuccessfully);
    } catch (e) {
      debugPrint(
          'FavouriteShopImageServiceFireStorageDataSourceImpl | deleteFavouriteShopImage | Error: $e');
      return false;
    }
  }
}
