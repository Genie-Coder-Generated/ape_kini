import 'package:cross_file/cross_file.dart';

import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product/applications/data/models/product_image_data.dart';
import 'package:product/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_image_service.dart';
import 'package:product/data/data_sources/fire_store_data_sources/i_data_sources/i_product_service_fire_store_data_source.dart';
import 'package:product/data/models/product_model.dart';
import 'package:product/domain/repositories/i_repositories/i_product_image_repository.dart';

class ProductImageRepositoryFireStorageDataSourceImpl
    extends IProductImageRepository {
  ProductImageRepositoryFireStorageDataSourceImpl({
    required this.iProductImageService,
    required this.iProductServiceFireStoreDataSource,
  });

  final IProductImageService iProductImageService;
  final IProductServiceFireStoreDataSource iProductServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> uploadProductImage(
      ProductImageData productImageData) async {
    try {
      final String shopId = productImageData.shopId;

      final XFile pickedFile = productImageData.pickedFile;

      final String? productId = productImageData.productId;
      final void Function(double progress)? onProgress =
          productImageData.onProgress;

      debugPrint(
          'ProductImageRepositoryFireStorageDataSourceImpl | uploadProductImage | productId:$productId');

      if (pickedFile == null) {
        return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataNotFound),
        );
      }

      String? imgUrl = await iProductImageService.uploadProductImage(
        pickedFile: pickedFile,
        fileName: productId,
        shopId: shopId,
        onProgress: onProgress,
      );
      if (imgUrl == null) {
        return const Left<FireStorageFailure, String>(
            FireStorageFailure(FireStorageFailureType.referenceNotFound));
      }

      ProductModel productModel = ProductModel(
        id: productId,
      );

      bool isUpdated = await iProductServiceFireStoreDataSource.updateProduct(
        product: productModel,
        shopId: shopId,
      );

      return Right<IFailure, String>(imgUrl);
    } catch (e) {
      debugPrint(
          'ProductImageRepositoryFireStorageDataSourceImpl | uploadFile | error: $e');
      return const Left<FireStorageFailure, String>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductImage(String imgUrl) async {
    try {
      bool isDeleted =
          await iProductImageService.deleteProductImage(imgUrl: imgUrl);

      return Right<IFailure, bool>(isDeleted);
    } catch (e) {
      debugPrint(
          'ProductImageRepositoryFireStorageDataSourceImpl | deleteFile | error: $e');
      return const Left<FireStorageFailure, bool>(
          FireStorageFailure(FireStorageFailureType.dataParsingFailure));
    }
  }
}
