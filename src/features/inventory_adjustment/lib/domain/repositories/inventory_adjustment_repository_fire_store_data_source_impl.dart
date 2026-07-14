import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_form_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_delete_data.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_list_query.dart';
import 'package:inventory_adjustment/applications/data/models/inventory_adjustment_query.dart';
import 'package:inventory_adjustment/data/data_sources/fire_store_data_sources/i_data_sources/i_inventory_adjustment_service_fire_store_data_source.dart';

import '../../data/models/inventory_adjustment_model.dart';
import '../entities/inventory_adjustment_entity.dart';
import 'i_repositories/i_inventory_adjustment_repository.dart';

class InventoryAdjustmentRepositoryFireStoreDataSourceImpl
    implements IInventoryAdjustmentRepository {
  InventoryAdjustmentRepositoryFireStoreDataSourceImpl(
      {required this.iInventoryAdjustmentServiceFireStoreDataSource});

  final IInventoryAdjustmentServiceFireStoreDataSource
      iInventoryAdjustmentServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveInventoryAdjustment(
      InventoryAdjustmentFormData inventoryAdjustmentFormData) async {
    try {
      InventoryAdjustmentEntity inventoryAdjustmentEntity =
          inventoryAdjustmentFormData.inventoryAdjustmentEntity;
      final InventoryAdjustmentModel inventoryAdjustmentModel =
          InventoryAdjustmentModel.fromJson(inventoryAdjustmentEntity.toJson());

      final String shopId = inventoryAdjustmentFormData.shopId;

      final String? inventoryAdjustmentId =
          await iInventoryAdjustmentServiceFireStoreDataSource
              .saveInventoryAdjustment(
        inventoryAdjustment: inventoryAdjustmentModel,
        shopId: shopId,
      );

      if (inventoryAdjustmentId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(inventoryAdjustmentId);
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentRepositoryFireStoreDataSourceImpl | saveInventoryAdjustment | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateInventoryAdjustment(
      InventoryAdjustmentFormData inventoryAdjustmentFormData) async {
    try {
      InventoryAdjustmentEntity inventoryAdjustmentEntity =
          inventoryAdjustmentFormData.inventoryAdjustmentEntity;
      final InventoryAdjustmentModel inventoryAdjustmentModel =
          InventoryAdjustmentModel.fromJson(inventoryAdjustmentEntity.toJson());

      final String shopId = inventoryAdjustmentFormData.shopId;

      bool isUpdated = await iInventoryAdjustmentServiceFireStoreDataSource
          .updateInventoryAdjustment(
        inventoryAdjustment: inventoryAdjustmentModel,
        shopId: shopId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentRepositoryFireStoreDataSourceImpl | updateInventoryAdjustment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteInventoryAdjustment(
      InventoryAdjustmentDeleteData inventoryAdjustmentDeleteData) async {
    try {
      String inventoryAdjustmentId =
          inventoryAdjustmentDeleteData.inventoryAdjustmentId;

      String shopId = inventoryAdjustmentDeleteData.shopId;

      bool hasDeleted = await iInventoryAdjustmentServiceFireStoreDataSource
          .deleteInventoryAdjustment(
        inventoryAdjustmentId: inventoryAdjustmentId,
        shopId: shopId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentRepositoryFireStoreDataSourceImpl | deleteInventoryAdjustment | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, InventoryAdjustmentEntity>> getInventoryAdjustment(
      InventoryAdjustmentQuery inventoryAdjustmentQuery) async {
    try {
      final String? inventoryAdjustmentId =
          inventoryAdjustmentQuery.inventoryAdjustmentId;

      final String? shopId = inventoryAdjustmentQuery.shopId;

      if (inventoryAdjustmentId == null || shopId == null) {
        return const Left<FireStoreDbFailure, InventoryAdjustmentEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final InventoryAdjustmentEntity? inventoryAdjustment =
          await iInventoryAdjustmentServiceFireStoreDataSource
              .getInventoryAdjustment(
        inventoryAdjustmentId: inventoryAdjustmentId,
        shopId: shopId,
      );

      if (inventoryAdjustment == null) {
        return const Left<DbFailure, InventoryAdjustmentEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, InventoryAdjustmentEntity>(inventoryAdjustment);
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentRepositoryFireStoreDataSourceImpl | getInventoryAdjustment | error: $e');
      return const Left<DbFailure, InventoryAdjustmentEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<InventoryAdjustmentEntity>>>
      getStreamAllInventoryAdjustments(
          InventoryAdjustmentListQuery inventoryAdjustmentListQuery) {
    try {
      final String? shopId = inventoryAdjustmentListQuery.shopId;

      if (shopId == null) {
        return none();
      }

      return optionOf<Stream<List<InventoryAdjustmentEntity>>>(
          iInventoryAdjustmentServiceFireStoreDataSource
              .getStreamAllInventoryAdjustments(
        shopId: shopId,
      ));
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentRepositoryFireStoreDataSourceImpl | getStreamAllInventoryAdjustments | error: $e');
      return none();
    }
  }
}
