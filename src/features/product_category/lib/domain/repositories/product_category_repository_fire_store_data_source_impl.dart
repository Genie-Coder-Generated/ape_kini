import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product_category/applications/data/models/product_category_form_data.dart';
import 'package:product_category/applications/data/models/product_category_delete_data.dart';
import 'package:product_category/applications/data/models/product_category_list_query.dart';
import 'package:product_category/applications/data/models/product_category_query.dart';
import 'package:product_category/data/data_sources/fire_store_data_sources/i_data_sources/i_product_category_service_fire_store_data_source.dart';

import '../../data/models/product_category_model.dart';
import '../entities/product_category_entity.dart';
import 'i_repositories/i_product_category_repository.dart';

class ProductCategoryRepositoryFireStoreDataSourceImpl
    implements IProductCategoryRepository {
  ProductCategoryRepositoryFireStoreDataSourceImpl(
      {required this.iProductCategoryServiceFireStoreDataSource});

  final IProductCategoryServiceFireStoreDataSource
      iProductCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveProductCategory(
      ProductCategoryFormData productCategoryFormData) async {
    try {
      ProductCategoryEntity productCategoryEntity =
          productCategoryFormData.productCategoryEntity;
      final ProductCategoryModel productCategoryModel =
          ProductCategoryModel.fromJson(productCategoryEntity.toJson());

      final String shopCategoryId = productCategoryFormData.shopCategoryId;

      final String? productCategoryId =
          await iProductCategoryServiceFireStoreDataSource.saveProductCategory(
        productCategory: productCategoryModel,
        shopCategoryId: shopCategoryId,
      );

      if (productCategoryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(productCategoryId);
    } catch (e) {
      debugPrint(
          'ProductCategoryRepositoryFireStoreDataSourceImpl | saveProductCategory | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateProductCategory(
      ProductCategoryFormData productCategoryFormData) async {
    try {
      ProductCategoryEntity productCategoryEntity =
          productCategoryFormData.productCategoryEntity;
      final ProductCategoryModel productCategoryModel =
          ProductCategoryModel.fromJson(productCategoryEntity.toJson());

      final String shopCategoryId = productCategoryFormData.shopCategoryId;

      bool isUpdated = await iProductCategoryServiceFireStoreDataSource
          .updateProductCategory(
        productCategory: productCategoryModel,
        shopCategoryId: shopCategoryId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ProductCategoryRepositoryFireStoreDataSourceImpl | updateProductCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductCategory(
      ProductCategoryDeleteData productCategoryDeleteData) async {
    try {
      String productCategoryId = productCategoryDeleteData.productCategoryId;

      String shopCategoryId = productCategoryDeleteData.shopCategoryId;

      bool hasDeleted = await iProductCategoryServiceFireStoreDataSource
          .deleteProductCategory(
        productCategoryId: productCategoryId,
        shopCategoryId: shopCategoryId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ProductCategoryRepositoryFireStoreDataSourceImpl | deleteProductCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ProductCategoryEntity>> getProductCategory(
      ProductCategoryQuery productCategoryQuery) async {
    try {
      final String? productCategoryId = productCategoryQuery.productCategoryId;

      final String? shopCategoryId = productCategoryQuery.shopCategoryId;

      if (productCategoryId == null || shopCategoryId == null) {
        return const Left<FireStoreDbFailure, ProductCategoryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ProductCategoryEntity? productCategory =
          await iProductCategoryServiceFireStoreDataSource.getProductCategory(
        productCategoryId: productCategoryId,
        shopCategoryId: shopCategoryId,
      );

      if (productCategory == null) {
        return const Left<DbFailure, ProductCategoryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ProductCategoryEntity>(productCategory);
    } catch (e) {
      debugPrint(
          'ProductCategoryRepositoryFireStoreDataSourceImpl | getProductCategory | error: $e');
      return const Left<DbFailure, ProductCategoryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ProductCategoryEntity>>> getStreamAllProductCategories(
      ProductCategoryListQuery productCategoryListQuery) {
    try {
      final String? shopCategoryId = productCategoryListQuery.shopCategoryId;

      if (shopCategoryId == null) {
        return none();
      }

      return optionOf<Stream<List<ProductCategoryEntity>>>(
          iProductCategoryServiceFireStoreDataSource
              .getStreamAllProductCategories(
        shopCategoryId: shopCategoryId,
      ));
    } catch (e) {
      debugPrint(
          'ProductCategoryRepositoryFireStoreDataSourceImpl | getStreamAllProductCategories | error: $e');
      return none();
    }
  }
}
