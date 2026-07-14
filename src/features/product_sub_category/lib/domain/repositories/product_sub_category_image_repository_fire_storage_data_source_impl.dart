import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_image_data.dart';
import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_sub_category_image_service.dart';
import 'package:product_sub_category/data/data_sources/fire_store_data_sources/i_data_sources/i_product_sub_category_service_fire_store_data_source.dart';
import 'package:product_sub_category/data/models/product_sub_category_model.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_image_repository.dart';

class ProductSubCategoryImageRepositoryFireStorageDataSourceImpl
    extends IProductSubCategoryImageRepository {
  ProductSubCategoryImageRepositoryFireStorageDataSourceImpl({
    required this.iProductSubCategoryImageService,
    required this.iProductSubCategoryServiceFireStoreDataSource,
  });

  final IProductSubCategoryImageService iProductSubCategoryImageService;
  final IProductSubCategoryServiceFireStoreDataSource
      iProductSubCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadProductSubCategoryImage(
      ProductSubCategoryImageData productSubCategoryImageData) async {
    try {
      final String shopCategoryId = productSubCategoryImageData.shopCategoryId;

      final String productCategoryId =
          productSubCategoryImageData.productCategoryId;

      final XFile pickedFile = productSubCategoryImageData.pickedFile;

      final String? productSubCategoryId =
          productSubCategoryImageData.productSubCategoryId;
      final void Function(double progress)? onProgress =
          productSubCategoryImageData.onProgress;

      debugPrint(
          'ProductSubCategoryImageRepositoryFireStorageDataSourceImpl | uploadProductSubCategoryImage | productSubCategoryId:$productSubCategoryId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl =
          await iProductSubCategoryImageService.uploadProductSubCategoryImage(
        pickedFile: pickedFile,
        fileName: productSubCategoryId,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ProductSubCategoryModel productSubCategoryModel = ProductSubCategoryModel(
        id: productSubCategoryId,
      );

      bool isUpdated = await iProductSubCategoryServiceFireStoreDataSource
          .updateProductSubCategory(
        productSubCategory: productSubCategoryModel,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductSubCategoryImage(
      String imgUrl) async {
    try {
      bool isDeleted = await iProductSubCategoryImageService
          .deleteProductSubCategoryImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
