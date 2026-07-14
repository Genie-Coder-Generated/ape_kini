import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product/applications/data/models/product_form_data.dart';
import 'package:product/applications/data/models/product_delete_data.dart';
import 'package:product/applications/data/models/product_list_query.dart';
import 'package:product/applications/data/models/product_query.dart';
import 'package:product/data/data_sources/fire_store_data_sources/i_data_sources/i_product_service_fire_store_data_source.dart';

import '../../data/models/product_model.dart';
import '../entities/product_entity.dart';
import 'i_repositories/i_product_repository.dart';

class ProductRepositoryFireStoreDataSourceImpl implements IProductRepository {
  ProductRepositoryFireStoreDataSourceImpl(
      {required this.iProductServiceFireStoreDataSource});

  final IProductServiceFireStoreDataSource iProductServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveProduct(
      ProductFormData productFormData) async {
    try {
      ProductEntity productEntity = productFormData.productEntity;
      final ProductModel productModel =
          ProductModel.fromJson(productEntity.toJson());

      final String shopId = productFormData.shopId;

      final String? productId =
          await iProductServiceFireStoreDataSource.saveProduct(
        product: productModel,
        shopId: shopId,
      );

      if (productId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(productId);
    } catch (e) {
      debugPrint(
          'ProductRepositoryFireStoreDataSourceImpl | saveProduct | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateProduct(
      ProductFormData productFormData) async {
    try {
      ProductEntity productEntity = productFormData.productEntity;
      final ProductModel productModel =
          ProductModel.fromJson(productEntity.toJson());

      final String shopId = productFormData.shopId;

      bool isUpdated = await iProductServiceFireStoreDataSource.updateProduct(
        product: productModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ProductRepositoryFireStoreDataSourceImpl | updateProduct | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProduct(
      ProductDeleteData productDeleteData) async {
    try {
      String productId = productDeleteData.productId;

      String shopId = productDeleteData.shopId;

      bool hasDeleted = await iProductServiceFireStoreDataSource.deleteProduct(
        productId: productId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ProductRepositoryFireStoreDataSourceImpl | deleteProduct | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ProductEntity>> getProduct(
      ProductQuery productQuery) async {
    try {
      final String? productId = productQuery.productId;

      final String? shopId = productQuery.shopId;

      if (productId == null || shopId == null) {
        return const Left<FireStoreDbFailure, ProductEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ProductEntity? product =
          await iProductServiceFireStoreDataSource.getProduct(
        productId: productId,
        shopId: shopId,
      );

      if (product == null) {
        return const Left<DbFailure, ProductEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ProductEntity>(product);
    } catch (e) {
      debugPrint(
          'ProductRepositoryFireStoreDataSourceImpl | getProduct | error: $e');
      return const Left<DbFailure, ProductEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ProductEntity>>> getStreamAllProducts(
      ProductListQuery productListQuery) {
    try {
      final String? shopId = productListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<ProductEntity>>>(
          iProductServiceFireStoreDataSource.getStreamAllProducts(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'ProductRepositoryFireStoreDataSourceImpl | getStreamAllProducts | error: $e');
      return none();
    }
  }
}
