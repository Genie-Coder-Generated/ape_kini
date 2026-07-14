import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product_category/applications/data/models/product_category_image_data.dart';
import 'package:product_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_category_image_service.dart';
import 'package:product_category/data/data_sources/fire_store_data_sources/i_data_sources/i_product_category_service_fire_store_data_source.dart';
import 'package:product_category/data/models/product_category_model.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_image_repository.dart';

class ProductCategoryImageRepositoryFireStorageDataSourceImpl
    extends IProductCategoryImageRepository {
  ProductCategoryImageRepositoryFireStorageDataSourceImpl({
    required this.iProductCategoryImageService,
    required this.iProductCategoryServiceFireStoreDataSource,
  });

  final IProductCategoryImageService iProductCategoryImageService;
  final IProductCategoryServiceFireStoreDataSource
      iProductCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadProductCategoryImage(
      ProductCategoryImageData productCategoryImageData) async {
    try {
      final String shopCategoryId = productCategoryImageData.shopCategoryId;

      final XFile pickedFile = productCategoryImageData.pickedFile;

      final String? productCategoryId =
          productCategoryImageData.productCategoryId;
      final void Function(double progress)? onProgress =
          productCategoryImageData.onProgress;

      debugPrint(
          'ProductCategoryImageRepositoryFireStorageDataSourceImpl | uploadProductCategoryImage | productCategoryId:$productCategoryId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl =
          await iProductCategoryImageService.uploadProductCategoryImage(
        pickedFile: pickedFile,
        fileName: productCategoryId,
        shopCategoryId: shopCategoryId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ProductCategoryModel productCategoryModel = ProductCategoryModel(
        id: productCategoryId,
      );

      bool isUpdated = await iProductCategoryServiceFireStoreDataSource
          .updateProductCategory(
        productCategory: productCategoryModel,
        shopCategoryId: shopCategoryId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ProductCategoryImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductCategoryImage(
      String imgUrl) async {
    try {
      bool isDeleted = await iProductCategoryImageService
          .deleteProductCategoryImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ProductCategoryImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
