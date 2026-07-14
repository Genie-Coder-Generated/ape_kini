import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery/constants/delivery_fire_store_path_const.dart';
import 'i_data_sources/i_delivery_service_fire_store_data_source.dart';

import '../../../domain/entities/delivery_entity.dart';
import '../../models/delivery_model.dart';

class DeliveryServiceFireStoreDataSourceImpl
    implements IDeliveryServiceFireStoreDataSource {
  DeliveryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDelivery({
    required DeliveryModel delivery,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          DeliveryFireStorePathConst.deliveryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? deliveryId = await iFireStoreDbCrudService.saveDocument(
        data: delivery.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Delivery Saved Successfully',
      );
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | saveDelivery | deliveryId: $deliveryId');

      if (deliveryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DeliveryModel(id: deliveryId).toJson(),
          collectionPath: collectionPath,
          id: deliveryId,
        );
        return deliveryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | saveDelivery | Error saving Delivery: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDelivery({
    required DeliveryModel delivery,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? deliveryId = delivery.id;

      if (deliveryId != null) {
        final String collectionPath =
            DeliveryFireStorePathConst.deliveryCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: delivery.toJson(),
          collectionPath: collectionPath,
          id: deliveryId,
          successTxt: 'Delivery updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | updateDelivery | Error updating Delivery: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDelivery({
    required String deliveryId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath =
          DeliveryFireStorePathConst.deliveryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: deliveryId,
        successTxt: 'Delivery deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | deleteDelivery | Error deleting Delivery: $e');
      return false;
    }
  }

  @override
  Future<DeliveryEntity?> getDelivery({
    required String deliveryId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = DeliveryFireStorePathConst.deliveryById(
        deliveryId: deliveryId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: deliveryId);

      return json != null ? DeliveryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | getDelivery | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DeliveryEntity>>? getStreamAllDeliveries({
    required String shopId,
    required String branchId,
  }) {
    try {
      final String collectionPath =
          DeliveryFireStorePathConst.deliveryCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => DeliveryModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DeliveryServiceFireStoreDataSourceImpl | getStreamAllDeliveries | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'pickedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
