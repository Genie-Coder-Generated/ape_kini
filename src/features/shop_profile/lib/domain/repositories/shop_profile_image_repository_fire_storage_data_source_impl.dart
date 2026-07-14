import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_profile/applications/data/models/shop_profile_image_data.dart';
import 'package:shop_profile/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_profile_image_service.dart';
import 'package:shop_profile/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_profile_service_fire_store_data_source.dart';
import 'package:shop_profile/data/models/shop_profile_model.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_image_repository.dart';

class ShopProfileImageRepositoryFireStorageDataSourceImpl
    extends IShopProfileImageRepository {
  ShopProfileImageRepositoryFireStorageDataSourceImpl({
    required this.iShopProfileImageService,
    required this.iShopProfileServiceFireStoreDataSource,
  });

  final IShopProfileImageService iShopProfileImageService;
  final IShopProfileServiceFireStoreDataSource
      iShopProfileServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadShopProfileImage(
      ShopProfileImageData shopProfileImageData) async {
    try {
      final XFile pickedFile = shopProfileImageData.pickedFile;

      final String? shopProfileId = shopProfileImageData.shopProfileId;
      final void Function(double progress)? onProgress =
          shopProfileImageData.onProgress;

      debugPrint(
          'ShopProfileImageRepositoryFireStorageDataSourceImpl | uploadShopProfileImage | shopProfileId:$shopProfileId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iShopProfileImageService.uploadShopProfileImage(
        pickedFile: pickedFile,
        fileName: shopProfileId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ShopProfileModel shopProfileModel = ShopProfileModel(
        id: shopProfileId,
      );

      bool isUpdated =
          await iShopProfileServiceFireStoreDataSource.updateShopProfile(
        shopProfile: shopProfileModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ShopProfileImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShopProfileImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iShopProfileImageService.deleteShopProfileImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ShopProfileImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
