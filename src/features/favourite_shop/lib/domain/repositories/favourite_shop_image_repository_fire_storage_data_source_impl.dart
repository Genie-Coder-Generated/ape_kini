import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:favourite_shop/applications/data/models/favourite_shop_image_data.dart';
import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/i_data_sources/i_favourite_shop_image_service.dart';
import 'package:favourite_shop/data/data_sources/fire_store_data_sources/i_data_sources/i_favourite_shop_service_fire_store_data_source.dart';
import 'package:favourite_shop/data/models/favourite_shop_model.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_image_repository.dart';
import 'package:auth/auth.dart';

class FavouriteShopImageRepositoryFireStorageDataSourceImpl
    extends IFavouriteShopImageRepository {
  FavouriteShopImageRepositoryFireStorageDataSourceImpl({
    required this.iFavouriteShopImageService,
    required this.iFavouriteShopServiceFireStoreDataSource,
    required this.iAuthStateServiceFirebaseAuthDataSource,
  });

  final IFavouriteShopImageService iFavouriteShopImageService;
  final IFavouriteShopServiceFireStoreDataSource
      iFavouriteShopServiceFireStoreDataSource;
  final IAuthStateServiceFirebaseAuthDataSource
      iAuthStateServiceFirebaseAuthDataSource;

  @override
  Future<Either<IFailure, String>> uploadFavouriteShopImage(
      FavouriteShopImageData favouriteShopImageData) async {
    try {
      final String? userId =
          iAuthStateServiceFirebaseAuthDataSource.getCurrentAuthUser()?.uid;

      if (userId == null) {
        return const Left<AuthFailure, String>(
            AuthFailure(AuthFailureType.userNotFound));
      }

      final XFile pickedFile = favouriteShopImageData.pickedFile;

      final String? favouriteShopId = favouriteShopImageData.favouriteShopId;
      final void Function(double progress)? onProgress =
          favouriteShopImageData.onProgress;

      debugPrint(
          'FavouriteShopImageRepositoryFireStorageDataSourceImpl | uploadFavouriteShopImage | favouriteShopId:$favouriteShopId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl =
          await iFavouriteShopImageService.uploadFavouriteShopImage(
        pickedFile: pickedFile,
        fileName: favouriteShopId,
        userId: userId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      FavouriteShopModel favouriteShopModel = FavouriteShopModel(
        shopId: favouriteShopId,
      );

      bool isUpdated =
          await iFavouriteShopServiceFireStoreDataSource.updateFavouriteShop(
        favouriteShop: favouriteShopModel,
        userId: userId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'FavouriteShopImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteFavouriteShopImage(String imgUrl) async {
    try {
      bool isDeleted = await iFavouriteShopImageService
          .deleteFavouriteShopImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'FavouriteShopImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
