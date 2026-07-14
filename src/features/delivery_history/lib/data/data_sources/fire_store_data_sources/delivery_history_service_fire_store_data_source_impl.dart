import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_history/constants/delivery_history_fire_store_path_const.dart';
import 'i_data_sources/i_delivery_history_service_fire_store_data_source.dart';

import '../../../domain/entities/delivery_history_entity.dart';
import '../../models/delivery_history_model.dart';

class DeliveryHistoryServiceFireStoreDataSourceImpl
    implements IDeliveryHistoryServiceFireStoreDataSource {
  DeliveryHistoryServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDeliveryHistory({
    required DeliveryHistoryModel deliveryHistory,
    required String riderId,
  }) async {
    try {
      final String collectionPath =
          DeliveryHistoryFireStorePathConst.deliveryHistoryCollection(
        riderId: riderId,
      );

      final String? deliveryHistoryId =
          await iFireStoreDbCrudService.saveDocument(
        data: deliveryHistory.toJson(),
        collectionPath: collectionPath,
        successTxt: 'DeliveryHistory Saved Successfully',
      );
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | saveDeliveryHistory | deliveryHistoryId: $deliveryHistoryId');

      if (deliveryHistoryId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DeliveryHistoryModel(id: deliveryHistoryId).toJson(),
          collectionPath: collectionPath,
          id: deliveryHistoryId,
        );
        return deliveryHistoryId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | saveDeliveryHistory | Error saving DeliveryHistory: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDeliveryHistory({
    required DeliveryHistoryModel deliveryHistory,
    required String riderId,
  }) async {
    try {
      final String? deliveryHistoryId = deliveryHistory.id;

      if (deliveryHistoryId != null) {
        final String collectionPath =
            DeliveryHistoryFireStorePathConst.deliveryHistoryCollection(
          riderId: riderId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: deliveryHistory.toJson(),
          collectionPath: collectionPath,
          id: deliveryHistoryId,
          successTxt: 'DeliveryHistory updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | updateDeliveryHistory | Error updating DeliveryHistory: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDeliveryHistory({
    required String deliveryHistoryId,
    required String riderId,
  }) async {
    try {
      final String collectionPath =
          DeliveryHistoryFireStorePathConst.deliveryHistoryCollection(
        riderId: riderId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: deliveryHistoryId,
        successTxt: 'DeliveryHistory deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | deleteDeliveryHistory | Error deleting DeliveryHistory: $e');
      return false;
    }
  }

  @override
  Future<DeliveryHistoryEntity?> getDeliveryHistory({
    required String deliveryHistoryId,
    required String riderId,
  }) async {
    try {
      final String collectionPath =
          DeliveryHistoryFireStorePathConst.deliveryHistoryById(
        deliveryHistoryId: deliveryHistoryId,
        riderId: riderId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: deliveryHistoryId);

      return json != null ? DeliveryHistoryModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | getDeliveryHistory | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DeliveryHistoryEntity>>? getStreamAllDeliveryHistories({
    required String riderId,
  }) {
    try {
      final String collectionPath =
          DeliveryHistoryFireStorePathConst.deliveryHistoryCollection(
        riderId: riderId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => DeliveryHistoryModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DeliveryHistoryServiceFireStoreDataSourceImpl | getStreamAllDeliveryHistories | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'pickedUpAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
