import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_form_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_delete_data.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_list_query.dart';
import 'package:product_sub_category/applications/data/models/product_sub_category_query.dart';
import 'package:product_sub_category/data/data_sources/fire_store_data_sources/i_data_sources/i_product_sub_category_service_fire_store_data_source.dart';

import '../../data/models/product_sub_category_model.dart';
import '../entities/product_sub_category_entity.dart';
import 'i_repositories/i_product_sub_category_repository.dart';

class ProductSubCategoryRepositoryFireStoreDataSourceImpl
    implements IProductSubCategoryRepository {
  ProductSubCategoryRepositoryFireStoreDataSourceImpl(
      {required this.iProductSubCategoryServiceFireStoreDataSource});

  final IProductSubCategoryServiceFireStoreDataSource
      iProductSubCategoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveProductSubCategory(
      ProductSubCategoryFormData productSubCategoryFormData) async {
    try {
      ProductSubCategoryEntity productSubCategoryEntity =
          productSubCategoryFormData.productSubCategoryEntity;
      final ProductSubCategoryModel productSubCategoryModel =
          ProductSubCategoryModel.fromJson(productSubCategoryEntity.toJson());

      final String shopCategoryId = productSubCategoryFormData.shopCategoryId;

      final String productCategoryId =
          productSubCategoryFormData.productCategoryId;

      final String? productSubCategoryId =
          await iProductSubCategoryServiceFireStoreDataSource
              .saveProductSubCategory(
        productSubCategory: productSubCategoryModel,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      if (productSubCategoryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(productSubCategoryId);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryRepositoryFireStoreDataSourceImpl | saveProductSubCategory | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateProductSubCategory(
      ProductSubCategoryFormData productSubCategoryFormData) async {
    try {
      ProductSubCategoryEntity productSubCategoryEntity =
          productSubCategoryFormData.productSubCategoryEntity;
      final ProductSubCategoryModel productSubCategoryModel =
          ProductSubCategoryModel.fromJson(productSubCategoryEntity.toJson());

      final String shopCategoryId = productSubCategoryFormData.shopCategoryId;

      final String productCategoryId =
          productSubCategoryFormData.productCategoryId;

      bool isUpdated = await iProductSubCategoryServiceFireStoreDataSource
          .updateProductSubCategory(
        productSubCategory: productSubCategoryModel,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryRepositoryFireStoreDataSourceImpl | updateProductSubCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductSubCategory(
      ProductSubCategoryDeleteData productSubCategoryDeleteData) async {
    try {
      String productSubCategoryId =
          productSubCategoryDeleteData.productSubCategoryId;

      String shopCategoryId = productSubCategoryDeleteData.shopCategoryId;

      String productCategoryId = productSubCategoryDeleteData.productCategoryId;

      bool hasDeleted = await iProductSubCategoryServiceFireStoreDataSource
          .deleteProductSubCategory(
        productSubCategoryId: productSubCategoryId,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryRepositoryFireStoreDataSourceImpl | deleteProductSubCategory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ProductSubCategoryEntity>> getProductSubCategory(
      ProductSubCategoryQuery productSubCategoryQuery) async {
    try {
      final String? productSubCategoryId =
          productSubCategoryQuery.productSubCategoryId;

      final String? shopCategoryId = productSubCategoryQuery.shopCategoryId;

      final String? productCategoryId =
          productSubCategoryQuery.productCategoryId;

      if (productSubCategoryId == null ||
          shopCategoryId == null ||
          productCategoryId == null) {
        return const Left<FireStoreDbFailure, ProductSubCategoryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ProductSubCategoryEntity? productSubCategory =
          await iProductSubCategoryServiceFireStoreDataSource
              .getProductSubCategory(
        productSubCategoryId: productSubCategoryId,
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      );

      if (productSubCategory == null) {
        return const Left<DbFailure, ProductSubCategoryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ProductSubCategoryEntity>(productSubCategory);
    } catch (e) {
      debugPrint(
          'ProductSubCategoryRepositoryFireStoreDataSourceImpl | getProductSubCategory | error: $e');
      return const Left<DbFailure, ProductSubCategoryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<ProductSubCategoryEntity>>>
      getStreamAllProductSubCategories(
          ProductSubCategoryListQuery productSubCategoryListQuery) {
    try {
      final String? shopCategoryId = productSubCategoryListQuery.shopCategoryId;

      final String? productCategoryId =
          productSubCategoryListQuery.productCategoryId;

      if (shopCategoryId == null || productCategoryId == null) {
        return none();
      }

      return optionOf<Stream<List<ProductSubCategoryEntity>>>(
          iProductSubCategoryServiceFireStoreDataSource
              .getStreamAllProductSubCategories(
        shopCategoryId: shopCategoryId,
        productCategoryId: productCategoryId,
      ));
    } catch (e) {
      debugPrint(
          'ProductSubCategoryRepositoryFireStoreDataSourceImpl | getStreamAllProductSubCategories | error: $e');
      return none();
    }
  }
}
