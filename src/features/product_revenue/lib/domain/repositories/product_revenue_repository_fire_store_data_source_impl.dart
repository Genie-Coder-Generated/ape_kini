import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:product_revenue/applications/data/models/product_revenue_form_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_delete_data.dart';
import 'package:product_revenue/applications/data/models/product_revenue_list_query.dart';
import 'package:product_revenue/applications/data/models/product_revenue_query.dart';
import 'package:product_revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_product_revenue_service_fire_store_data_source.dart';

import '../../data/models/product_revenue_model.dart';
import '../entities/product_revenue_entity.dart';
import 'i_repositories/i_product_revenue_repository.dart';

class ProductRevenueRepositoryFireStoreDataSourceImpl
    implements IProductRevenueRepository {
  ProductRevenueRepositoryFireStoreDataSourceImpl(
      {required this.iProductRevenueServiceFireStoreDataSource});

  final IProductRevenueServiceFireStoreDataSource
      iProductRevenueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveProductRevenue(
      ProductRevenueFormData productRevenueFormData) async {
    try {
      ProductRevenueEntity productRevenueEntity =
          productRevenueFormData.productRevenueEntity;
      final ProductRevenueModel productRevenueModel =
          ProductRevenueModel.fromJson(productRevenueEntity.toJson());

      final String shopId = productRevenueFormData.shopId;

      final String productId = productRevenueFormData.productId;

      final String? productRevenueId =
          await iProductRevenueServiceFireStoreDataSource.saveProductRevenue(
        productRevenue: productRevenueModel,
        shopId: shopId,
        productId: productId,
      );

      if (productRevenueId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(productRevenueId);
    } catch (e) {
      debugPrint(
          'ProductRevenueRepositoryFireStoreDataSourceImpl | saveProductRevenue | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateProductRevenue(
      ProductRevenueFormData productRevenueFormData) async {
    try {
      ProductRevenueEntity productRevenueEntity =
          productRevenueFormData.productRevenueEntity;
      final ProductRevenueModel productRevenueModel =
          ProductRevenueModel.fromJson(productRevenueEntity.toJson());

      final String shopId = productRevenueFormData.shopId;

      final String productId = productRevenueFormData.productId;

      bool isUpdated =
          await iProductRevenueServiceFireStoreDataSource.updateProductRevenue(
        productRevenue: productRevenueModel,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'ProductRevenueRepositoryFireStoreDataSourceImpl | updateProductRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteProductRevenue(
      ProductRevenueDeleteData productRevenueDeleteData) async {
    try {
      String productRevenueId = productRevenueDeleteData.productRevenueId;

      String shopId = productRevenueDeleteData.shopId;

      String productId = productRevenueDeleteData.productId;

      bool hasDeleted =
          await iProductRevenueServiceFireStoreDataSource.deleteProductRevenue(
        productRevenueId: productRevenueId,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'ProductRevenueRepositoryFireStoreDataSourceImpl | deleteProductRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, ProductRevenueEntity>> getProductRevenue(
      ProductRevenueQuery productRevenueQuery) async {
    try {
      final String? productRevenueId = productRevenueQuery.productRevenueId;

      final String? shopId = productRevenueQuery.shopId;

      final String? productId = productRevenueQuery.productId;

      if (productRevenueId == null || shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, ProductRevenueEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final ProductRevenueEntity? productRevenue =
          await iProductRevenueServiceFireStoreDataSource.getProductRevenue(
        productRevenueId: productRevenueId,
        shopId: shopId,
        productId: productId,
      );

      if (productRevenue == null) {
        return const Left<DbFailure, ProductRevenueEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, ProductRevenueEntity>(productRevenue);
    } catch (e) {
      debugPrint(
          'ProductRevenueRepositoryFireStoreDataSourceImpl | getProductRevenue | error: $e');
      return const Left<DbFailure, ProductRevenueEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<ProductRevenueEntity>>> getAllProductRevenues(
      ProductRevenueListQuery productRevenueListQuery) async {
    try {
      final String? shopId = productRevenueListQuery.shopId;

      final String? productId = productRevenueListQuery.productId;

      if (shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, List<ProductRevenueEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<ProductRevenueEntity>? allProductRevenues =
          await iProductRevenueServiceFireStoreDataSource.getAllProductRevenues(
        shopId: shopId,
        productId: productId,
      );

      if (allProductRevenues != null) {
        return Right<IFailure, List<ProductRevenueEntity>>(allProductRevenues);
      }

      return const Left<DbFailure, List<ProductRevenueEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'ProductRevenueRepositoryFireStoreDataSourceImpl | getAllProductRevenues | error: $e');
      return const Left<DbFailure, List<ProductRevenueEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
