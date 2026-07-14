import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_fire_store_path_const.dart';
import 'i_data_sources/i_inventory_adjustment_service_fire_store_data_source.dart';

import '../../../domain/entities/inventory_adjustment_entity.dart';
import '../../models/inventory_adjustment_model.dart';

class InventoryAdjustmentServiceFireStoreDataSourceImpl
    implements IInventoryAdjustmentServiceFireStoreDataSource {
  InventoryAdjustmentServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveInventoryAdjustment({
    required InventoryAdjustmentModel inventoryAdjustment,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          InventoryAdjustmentFireStorePathConst.inventoryAdjustmentCollection(
        shopId: shopId,
      );

      final String? inventoryAdjustmentId =
          await iFireStoreDbCrudService.saveDocument(
        data: inventoryAdjustment.toJson(),
        collectionPath: collectionPath,
        successTxt: 'InventoryAdjustment Saved Successfully',
      );
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | saveInventoryAdjustment | inventoryAdjustmentId: $inventoryAdjustmentId');

      if (inventoryAdjustmentId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: InventoryAdjustmentModel(id: inventoryAdjustmentId).toJson(),
          collectionPath: collectionPath,
          id: inventoryAdjustmentId,
        );
        return inventoryAdjustmentId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | saveInventoryAdjustment | Error saving InventoryAdjustment: $e');
      return null;
    }
  }

  @override
  Future<bool> updateInventoryAdjustment({
    required InventoryAdjustmentModel inventoryAdjustment,
    required String shopId,
  }) async {
    try {
      final String? inventoryAdjustmentId = inventoryAdjustment.id;

      if (inventoryAdjustmentId != null) {
        final String collectionPath =
            InventoryAdjustmentFireStorePathConst.inventoryAdjustmentCollection(
          shopId: shopId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: inventoryAdjustment.toJson(),
          collectionPath: collectionPath,
          id: inventoryAdjustmentId,
          successTxt: 'InventoryAdjustment updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | updateInventoryAdjustment | Error updating InventoryAdjustment: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteInventoryAdjustment({
    required String inventoryAdjustmentId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          InventoryAdjustmentFireStorePathConst.inventoryAdjustmentCollection(
        shopId: shopId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: inventoryAdjustmentId,
        successTxt: 'InventoryAdjustment deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | deleteInventoryAdjustment | Error deleting InventoryAdjustment: $e');
      return false;
    }
  }

  @override
  Future<InventoryAdjustmentEntity?> getInventoryAdjustment({
    required String inventoryAdjustmentId,
    required String shopId,
  }) async {
    try {
      final String collectionPath =
          InventoryAdjustmentFireStorePathConst.inventoryAdjustmentById(
        inventoryAdjustmentId: inventoryAdjustmentId,
        shopId: shopId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: inventoryAdjustmentId);

      return json != null ? InventoryAdjustmentModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | getInventoryAdjustment | error: $e');
      return null;
    }
  }

  @override
  Stream<List<InventoryAdjustmentEntity>>? getStreamAllInventoryAdjustments({
    required String shopId,
  }) {
    try {
      final String collectionPath =
          InventoryAdjustmentFireStorePathConst.inventoryAdjustmentCollection(
        shopId: shopId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => InventoryAdjustmentModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'InventoryAdjustmentServiceFireStoreDataSourceImpl | getStreamAllInventoryAdjustments | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'previousQuantity',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
