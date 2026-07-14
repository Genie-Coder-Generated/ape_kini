import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:revenue/applications/data/models/revenue_form_data.dart';
import 'package:revenue/applications/data/models/revenue_delete_data.dart';
import 'package:revenue/applications/data/models/revenue_list_query.dart';
import 'package:revenue/applications/data/models/revenue_query.dart';
import 'package:revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_revenue_service_fire_store_data_source.dart';

import '../../data/models/revenue_model.dart';
import '../entities/revenue_entity.dart';
import 'i_repositories/i_revenue_repository.dart';

class RevenueRepositoryFireStoreDataSourceImpl implements IRevenueRepository {
  RevenueRepositoryFireStoreDataSourceImpl(
      {required this.iRevenueServiceFireStoreDataSource});

  final IRevenueServiceFireStoreDataSource iRevenueServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveRevenue(
      RevenueFormData revenueFormData) async {
    try {
      RevenueEntity revenueEntity = revenueFormData.revenueEntity;
      final RevenueModel revenueModel =
          RevenueModel.fromJson(revenueEntity.toJson());

      final String shopId = revenueFormData.shopId;

      final String branchId = revenueFormData.branchId;

      final String? revenueId =
          await iRevenueServiceFireStoreDataSource.saveRevenue(
        revenue: revenueModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (revenueId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(revenueId);
    } catch (e) {
      debugPrint(
          'RevenueRepositoryFireStoreDataSourceImpl | saveRevenue | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateRevenue(
      RevenueFormData revenueFormData) async {
    try {
      RevenueEntity revenueEntity = revenueFormData.revenueEntity;
      final RevenueModel revenueModel =
          RevenueModel.fromJson(revenueEntity.toJson());

      final String shopId = revenueFormData.shopId;

      final String branchId = revenueFormData.branchId;

      bool isUpdated = await iRevenueServiceFireStoreDataSource.updateRevenue(
        revenue: revenueModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'RevenueRepositoryFireStoreDataSourceImpl | updateRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteRevenue(
      RevenueDeleteData revenueDeleteData) async {
    try {
      String revenueId = revenueDeleteData.revenueId;

      String shopId = revenueDeleteData.shopId;

      String branchId = revenueDeleteData.branchId;

      bool hasDeleted = await iRevenueServiceFireStoreDataSource.deleteRevenue(
        revenueId: revenueId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'RevenueRepositoryFireStoreDataSourceImpl | deleteRevenue | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, RevenueEntity>> getRevenue(
      RevenueQuery revenueQuery) async {
    try {
      final String? revenueId = revenueQuery.revenueId;

      final String? shopId = revenueQuery.shopId;

      final String? branchId = revenueQuery.branchId;

      if (revenueId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, RevenueEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final RevenueEntity? revenue =
          await iRevenueServiceFireStoreDataSource.getRevenue(
        revenueId: revenueId,
        shopId: shopId,
        branchId: branchId,
      );

      if (revenue == null) {
        return const Left<DbFailure, RevenueEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, RevenueEntity>(revenue);
    } catch (e) {
      debugPrint(
          'RevenueRepositoryFireStoreDataSourceImpl | getRevenue | error: $e');
      return const Left<DbFailure, RevenueEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, List<RevenueEntity>>> getAllRevenues(
      RevenueListQuery revenueListQuery) async {
    try {
      final String? shopId = revenueListQuery.shopId;

      final String? branchId = revenueListQuery.branchId;

      if (shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, List<RevenueEntity>>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }

      final List<RevenueEntity>? allRevenues =
          await iRevenueServiceFireStoreDataSource.getAllRevenues(
        shopId: shopId,
        branchId: branchId,
      );

      if (allRevenues != null) {
        return Right<IFailure, List<RevenueEntity>>(allRevenues);
      }

      return const Left<DbFailure, List<RevenueEntity>>(
          DbFailure(DbFailureType.dataNotFound));
    } catch (e) {
      debugPrint(
          'RevenueRepositoryFireStoreDataSourceImpl | getAllRevenues | error: $e');
      return const Left<DbFailure, List<RevenueEntity>>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }
}
