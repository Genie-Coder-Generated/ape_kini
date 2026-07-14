import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:shop_category/applications/data/models/shop_category_image_data.dart';
import 'package:shop_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_category_image_service.dart';
import 'package:shop_category/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_category_service_fire_store_data_source.dart';
import 'package:shop_category/data/models/shop_category_model.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_image_repository.dart';

class ShopCategoryImageRepositoryFireStorageDataSourceImpl
    extends IShopCategoryImageRepository {
  ShopCategoryImageRepositoryFireStorageDataSourceImpl({
    required this.iShopCategoryImageService,
    required this.iShopCategoryServiceFireStoreDataSource,
  });

  final IShopCategoryImageService iShopCategoryImageService;
  final IShopCategoryServiceFireStoreDataSource
      iShopCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadShopCategoryImage(
      ShopCategoryImageData shopCategoryImageData) async {
    try {
      final XFile pickedFile = shopCategoryImageData.pickedFile;

      final String? shopCategoryId = shopCategoryImageData.shopCategoryId;
      final void Function(double progress)? onProgress =
          shopCategoryImageData.onProgress;

      debugPrint(
          'ShopCategoryImageRepositoryFireStorageDataSourceImpl | uploadShopCategoryImage | shopCategoryId:$shopCategoryId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iShopCategoryImageService.uploadShopCategoryImage(
        pickedFile: pickedFile,
        fileName: shopCategoryId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ShopCategoryModel shopCategoryModel = ShopCategoryModel(
        id: shopCategoryId,
      );

      bool isUpdated =
          await iShopCategoryServiceFireStoreDataSource.updateShopCategory(
        shopCategory: shopCategoryModel,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ShopCategoryImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteShopCategoryImage(String imgUrl) async {
    try {
      bool isDeleted = await iShopCategoryImageService.deleteShopCategoryImage(
          imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ShopCategoryImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
