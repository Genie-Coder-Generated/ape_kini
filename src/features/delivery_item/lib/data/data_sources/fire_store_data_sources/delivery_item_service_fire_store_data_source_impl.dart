import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_item/constants/delivery_item_fire_store_path_const.dart';
import 'i_data_sources/i_delivery_item_service_fire_store_data_source.dart';

import '../../../domain/entities/delivery_item_entity.dart';
import '../../models/delivery_item_model.dart';

class DeliveryItemServiceFireStoreDataSourceImpl
    implements IDeliveryItemServiceFireStoreDataSource {
  DeliveryItemServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDeliveryItem({
    required DeliveryItemModel deliveryItem,
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) async {
    try {
      final String collectionPath =
          DeliveryItemFireStorePathConst.deliveryItemCollection(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      final String? deliveryItemId = await iFireStoreDbCrudService.saveDocument(
        data: deliveryItem.toJson(),
        collectionPath: collectionPath,
        successTxt: 'DeliveryItem Saved Successfully',
      );
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | saveDeliveryItem | deliveryItemId: $deliveryItemId');

      if (deliveryItemId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DeliveryItemModel(id: deliveryItemId).toJson(),
          collectionPath: collectionPath,
          id: deliveryItemId,
        );
        return deliveryItemId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | saveDeliveryItem | Error saving DeliveryItem: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDeliveryItem({
    required DeliveryItemModel deliveryItem,
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) async {
    try {
      final String? deliveryItemId = deliveryItem.id;

      if (deliveryItemId != null) {
        final String collectionPath =
            DeliveryItemFireStorePathConst.deliveryItemCollection(
          shopId: shopId,
          branchId: branchId,
          deliveryId: deliveryId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: deliveryItem.toJson(),
          collectionPath: collectionPath,
          id: deliveryItemId,
          successTxt: 'DeliveryItem updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | updateDeliveryItem | Error updating DeliveryItem: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDeliveryItem({
    required String deliveryItemId,
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) async {
    try {
      final String collectionPath =
          DeliveryItemFireStorePathConst.deliveryItemCollection(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: deliveryItemId,
        successTxt: 'DeliveryItem deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | deleteDeliveryItem | Error deleting DeliveryItem: $e');
      return false;
    }
  }

  @override
  Future<DeliveryItemEntity?> getDeliveryItem({
    required String deliveryItemId,
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) async {
    try {
      final String collectionPath =
          DeliveryItemFireStorePathConst.deliveryItemById(
        deliveryItemId: deliveryItemId,
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: deliveryItemId);

      return json != null ? DeliveryItemModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | getDeliveryItem | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DeliveryItemEntity>>? getStreamAllDeliveryItems({
    required String shopId,
    required String branchId,
    required String deliveryId,
  }) {
    try {
      final String collectionPath =
          DeliveryItemFireStorePathConst.deliveryItemCollection(
        shopId: shopId,
        branchId: branchId,
        deliveryId: deliveryId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => DeliveryItemModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DeliveryItemServiceFireStoreDataSourceImpl | getStreamAllDeliveryItems | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'deliveredQty',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
