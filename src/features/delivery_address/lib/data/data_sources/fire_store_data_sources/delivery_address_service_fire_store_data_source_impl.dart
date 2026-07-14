import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:delivery_address/constants/delivery_address_fire_store_path_const.dart';
import 'i_data_sources/i_delivery_address_service_fire_store_data_source.dart';

import '../../../domain/entities/delivery_address_entity.dart';
import '../../models/delivery_address_model.dart';

class DeliveryAddressServiceFireStoreDataSourceImpl
    implements IDeliveryAddressServiceFireStoreDataSource {
  DeliveryAddressServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveDeliveryAddress({
    required DeliveryAddressModel deliveryAddress,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          DeliveryAddressFireStorePathConst.deliveryAddressCollection(
        userId: userId,
      );

      final String? deliveryAddressId =
          await iFireStoreDbCrudService.saveDocument(
        data: deliveryAddress.toJson(),
        collectionPath: collectionPath,
        successTxt: 'DeliveryAddress Saved Successfully',
      );
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | saveDeliveryAddress | deliveryAddressId: $deliveryAddressId');

      if (deliveryAddressId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: DeliveryAddressModel(id: deliveryAddressId).toJson(),
          collectionPath: collectionPath,
          id: deliveryAddressId,
        );
        return deliveryAddressId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | saveDeliveryAddress | Error saving DeliveryAddress: $e');
      return null;
    }
  }

  @override
  Future<bool> updateDeliveryAddress({
    required DeliveryAddressModel deliveryAddress,
    required String userId,
  }) async {
    try {
      final String? deliveryAddressId = deliveryAddress.id;

      if (deliveryAddressId != null) {
        final String collectionPath =
            DeliveryAddressFireStorePathConst.deliveryAddressCollection(
          userId: userId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: deliveryAddress.toJson(),
          collectionPath: collectionPath,
          id: deliveryAddressId,
          successTxt: 'DeliveryAddress updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | updateDeliveryAddress | Error updating DeliveryAddress: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteDeliveryAddress({
    required String deliveryAddressId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          DeliveryAddressFireStorePathConst.deliveryAddressCollection(
        userId: userId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: deliveryAddressId,
        successTxt: 'DeliveryAddress deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | deleteDeliveryAddress | Error deleting DeliveryAddress: $e');
      return false;
    }
  }

  @override
  Future<DeliveryAddressEntity?> getDeliveryAddress({
    required String deliveryAddressId,
    required String userId,
  }) async {
    try {
      final String collectionPath =
          DeliveryAddressFireStorePathConst.deliveryAddressById(
        deliveryAddressId: deliveryAddressId,
        userId: userId,
      );

      final Map<String, dynamic>? json =
          await iFireStoreDbCrudService.getDocumentById(
              collectionPath: collectionPath, id: deliveryAddressId);

      return json != null ? DeliveryAddressModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | getDeliveryAddress | error: $e');
      return null;
    }
  }

  @override
  Stream<List<DeliveryAddressEntity>>? getStreamAllDeliveryAddresss({
    required String userId,
  }) {
    try {
      final String collectionPath =
          DeliveryAddressFireStorePathConst.deliveryAddressCollection(
        userId: userId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream(
              (json) => DeliveryAddressModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'DeliveryAddressServiceFireStoreDataSourceImpl | getStreamAllDeliveryAddresss | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
