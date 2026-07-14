import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory/constants/inventory_fire_store_path_const.dart';
import 'i_data_sources/i_inventory_service_fire_store_data_source.dart';

import '../../../domain/entities/inventory_entity.dart';
import '../../models/inventory_model.dart';

class InventoryServiceFireStoreDataSourceImpl
    implements IInventoryServiceFireStoreDataSource {
  InventoryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveInventory({
    required InventoryModel inventory,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          InventoryFireStorePathConst.inventoryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? inventoryId = await iFireStoreDbCrudService.saveDocument(
        data: inventory.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Inventory Saved Successfully',
      );
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | saveInventory | inventoryId: $inventoryId');

      if (inventoryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: InventoryModel(batchId: inventoryId).toJson(),
          collectionPath: collectionPath,
          id: inventoryId,
        );
        return inventoryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | saveInventory | Error saving Inventory: $e');
      return null;
    }
  }

  @override
  Future<bool> updateInventory({
    required InventoryModel inventory,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? inventoryId = inventory.batchId;

      if (inventoryId != null) {
        final String collectionPath =
            InventoryFireStorePathConst.inventoryCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: inventory.toJson(),
          collectionPath: collectionPath,
          id: inventoryId,
          successTxt: 'Inventory updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | updateInventory | Error updating Inventory: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteInventory({
    required String inventoryId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          InventoryFireStorePathConst.inventoryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: inventoryId,
        successTxt: 'Inventory deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | deleteInventory | Error deleting Inventory: $e');
      return false;
    }
  }

  @override
  Future<InventoryEntity?> getInventory({
    required String inventoryId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = InventoryFireStorePathConst.inventoryById(
        inventoryId: inventoryId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: inventoryId);

      return json != null ? InventoryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | getInventory | error: $e');
      return null;
    }
  }

  @override
  Stream<List<InventoryEntity>>? getStreamAllInventories({
    required String shopId,
    required String branchId,
  }) {
    try {
      final String collectionPath =
          InventoryFireStorePathConst.inventoryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => InventoryModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'InventoryServiceFireStoreDataSourceImpl | getStreamAllInventories | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'lastSoldAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
