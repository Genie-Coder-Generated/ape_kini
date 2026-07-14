import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_form_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_delete_data.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_list_query.dart';
import 'package:selling_unit_revenue/applications/data/models/selling_unit_revenue_query.dart';
import 'package:selling_unit_revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_selling_unit_revenue_service_fire_store_data_source.dart';

import '../../data/models/selling_unit_revenue_model.dart';
import '../entities/selling_unit_revenue_entity.dart';
import 'i_repositories/i_selling_unit_revenue_repository.dart';

class SellingUnitRevenueRepositoryFireStoreDataSourceImpl
    implements ISellingUnitRevenueRepository {
  SellingUnitRevenueRepositoryFireStoreDataSourceImpl(
      {required this.iSellingUnitRevenueServiceFireStoreDataSource});

  final ISellingUnitRevenueServiceFireStoreDataSource
      iSellingUnitRevenueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveSellingUnitRevenue(
      SellingUnitRevenueFormData sellingUnitRevenueFormData) async {
    try {
      SellingUnitRevenueEntity sellingUnitRevenueEntity =
          sellingUnitRevenueFormData.sellingUnitRevenueEntity;
      final SellingUnitRevenueModel sellingUnitRevenueModel =
          SellingUnitRevenueModel.fromJson(sellingUnitRevenueEntity.toJson());

      final String shopId = sellingUnitRevenueFormData.shopId;

      final String productId = sellingUnitRevenueFormData.productId;

      final String? sellingUnitRevenueId =
          await iSellingUnitRevenueServiceFireStoreDataSource
              .saveSellingUnitRevenue(
        sellingUnitRevenue: sellingUnitRevenueModel,
        shopId: shopId,
        productId: productId,
      );

      if (sellingUnitRevenueId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(sellingUnitRevenueId);
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueRepositoryFireStoreDataSourceImpl | saveSellingUnitRevenue | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateSellingUnitRevenue(
      SellingUnitRevenueFormData sellingUnitRevenueFormData) async {
    try {
      SellingUnitRevenueEntity sellingUnitRevenueEntity =
          sellingUnitRevenueFormData.sellingUnitRevenueEntity;
      final SellingUnitRevenueModel sellingUnitRevenueModel =
          SellingUnitRevenueModel.fromJson(sellingUnitRevenueEntity.toJson());

      final String shopId = sellingUnitRevenueFormData.shopId;

      final String productId = sellingUnitRevenueFormData.productId;

      bool isUpdated = await iSellingUnitRevenueServiceFireStoreDataSource
          .updateSellingUnitRevenue(
        sellingUnitRevenue: sellingUnitRevenueModel,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueRepositoryFireStoreDataSourceImpl | updateSellingUnitRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteSellingUnitRevenue(
      SellingUnitRevenueDeleteData sellingUnitRevenueDeleteData) async {
    try {
      String sellingUnitRevenueId =
          sellingUnitRevenueDeleteData.sellingUnitRevenueId;

      String shopId = sellingUnitRevenueDeleteData.shopId;

      String productId = sellingUnitRevenueDeleteData.productId;

      bool hasDeleted = await iSellingUnitRevenueServiceFireStoreDataSource
          .deleteSellingUnitRevenue(
        sellingUnitRevenueId: sellingUnitRevenueId,
        shopId: shopId,
        productId: productId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueRepositoryFireStoreDataSourceImpl | deleteSellingUnitRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, SellingUnitRevenueEntity>> getSellingUnitRevenue(
      SellingUnitRevenueQuery sellingUnitRevenueQuery) async {
    try {
      final String? sellingUnitRevenueId =
          sellingUnitRevenueQuery.sellingUnitRevenueId;

      final String? shopId = sellingUnitRevenueQuery.shopId;

      final String? productId = sellingUnitRevenueQuery.productId;

      if (sellingUnitRevenueId == null || shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, SellingUnitRevenueEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final SellingUnitRevenueEntity? sellingUnitRevenue =
          await iSellingUnitRevenueServiceFireStoreDataSource
              .getSellingUnitRevenue(
        sellingUnitRevenueId: sellingUnitRevenueId,
        shopId: shopId,
        productId: productId,
      );

      if (sellingUnitRevenue == null) {
        return const Left<DbFailure, SellingUnitRevenueEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, SellingUnitRevenueEntity>(sellingUnitRevenue);
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueRepositoryFireStoreDataSourceImpl | getSellingUnitRevenue | error: $e');
      return const Left<DbFailure, SellingUnitRevenueEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<SellingUnitRevenueEntity>>>
      getAllSellingUnitRevenues(
          SellingUnitRevenueListQuery sellingUnitRevenueListQuery) async {
    try {
      final String? shopId = sellingUnitRevenueListQuery.shopId;

      final String? productId = sellingUnitRevenueListQuery.productId;

      if (shopId == null || productId == null) {
        return const Left<FireStoreDbFailure, List<SellingUnitRevenueEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<SellingUnitRevenueEntity>? allSellingUnitRevenues =
          await iSellingUnitRevenueServiceFireStoreDataSource
              .getAllSellingUnitRevenues(
        shopId: shopId,
        productId: productId,
      );

      if (allSellingUnitRevenues != null) {
        return Right<IFailure, List<SellingUnitRevenueEntity>>(
            allSellingUnitRevenues);
      }

      return const Left<DbFailure, List<SellingUnitRevenueEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'SellingUnitRevenueRepositoryFireStoreDataSourceImpl | getAllSellingUnitRevenues | error: $e');
      return const Left<DbFailure, List<SellingUnitRevenueEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
