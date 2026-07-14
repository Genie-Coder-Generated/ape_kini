import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory/applications/data/models/inventory_form_data.dart';
import 'package:inventory/applications/data/models/inventory_delete_data.dart';
import 'package:inventory/applications/data/models/inventory_list_query.dart';
import 'package:inventory/applications/data/models/inventory_query.dart';
import 'package:inventory/data/data_sources/fire_store_data_sources/i_data_sources/i_inventory_service_fire_store_data_source.dart';

import '../../data/models/inventory_model.dart';
import '../entities/inventory_entity.dart';
import 'i_repositories/i_inventory_repository.dart';

class InventoryRepositoryFireStoreDataSourceImpl
    implements IInventoryRepository {
  InventoryRepositoryFireStoreDataSourceImpl(
      {required this.iInventoryServiceFireStoreDataSource});

  final IInventoryServiceFireStoreDataSource
      iInventoryServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveInventory(
      InventoryFormData inventoryFormData) async {
    try {
      InventoryEntity inventoryEntity = inventoryFormData.inventoryEntity;
      final InventoryModel inventoryModel =
          InventoryModel.fromJson(inventoryEntity.toJson());

      final String shopId = inventoryFormData.shopId;

      final String branchId = inventoryFormData.branchId;

      final String? inventoryId =
          await iInventoryServiceFireStoreDataSource.saveInventory(
        inventory: inventoryModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (inventoryId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(inventoryId);
    } catch (e) {
      debugPrint(
          'InventoryRepositoryFireStoreDataSourceImpl | saveInventory | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateInventory(
      InventoryFormData inventoryFormData) async {
    try {
      InventoryEntity inventoryEntity = inventoryFormData.inventoryEntity;
      final InventoryModel inventoryModel =
          InventoryModel.fromJson(inventoryEntity.toJson());

      final String shopId = inventoryFormData.shopId;

      final String branchId = inventoryFormData.branchId;

      bool isUpdated =
          await iInventoryServiceFireStoreDataSource.updateInventory(
        inventory: inventoryModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'InventoryRepositoryFireStoreDataSourceImpl | updateInventory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteInventory(
      InventoryDeleteData inventoryDeleteData) async {
    try {
      String inventoryId = inventoryDeleteData.inventoryId;

      String shopId = inventoryDeleteData.shopId;

      String branchId = inventoryDeleteData.branchId;

      bool hasDeleted =
          await iInventoryServiceFireStoreDataSource.deleteInventory(
        inventoryId: inventoryId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'InventoryRepositoryFireStoreDataSourceImpl | deleteInventory | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, InventoryEntity>> getInventory(
      InventoryQuery inventoryQuery) async {
    try {
      final String? inventoryId = inventoryQuery.inventoryId;

      final String? shopId = inventoryQuery.shopId;

      final String? branchId = inventoryQuery.branchId;

      if (inventoryId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, InventoryEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final InventoryEntity? inventory =
          await iInventoryServiceFireStoreDataSource.getInventory(
        inventoryId: inventoryId,
        shopId: shopId,
        branchId: branchId,
      );

      if (inventory == null) {
        return const Left<DbFailure, InventoryEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, InventoryEntity>(inventory);
    } catch (e) {
      debugPrint(
          'InventoryRepositoryFireStoreDataSourceImpl | getInventory | error: $e');
      return const Left<DbFailure, InventoryEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<InventoryEntity>>> getStreamAllInventories(
      InventoryListQuery inventoryListQuery) {
    try {
      final String? shopId = inventoryListQuery.shopId;

      final String? branchId = inventoryListQuery.branchId;

      if (shopId == null || branchId == null) {
        return none();
      }

      return optionOf<Stream<List<InventoryEntity>>>(
          iInventoryServiceFireStoreDataSource.getStreamAllInventories(
        shopId: shopId,
        branchId: branchId,
      ));
    } catch (e) {
      debugPrint(
          'InventoryRepositoryFireStoreDataSourceImpl | getStreamAllInventories | error: $e');
      return none();
    }
  }
}
