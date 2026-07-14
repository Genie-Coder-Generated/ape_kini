import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:order/constants/order_fire_store_path_const.dart';
import 'i_data_sources/i_order_service_fire_store_data_source.dart';

import '../../../domain/entities/order_entity.dart';
import '../../models/order_model.dart';

class OrderServiceFireStoreDataSourceImpl
    implements IOrderServiceFireStoreDataSource {
  OrderServiceFireStoreDataSourceImpl({required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveOrder({
    required OrderModel order,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = OrderFireStorePathConst.orderCollection(
        shopId: shopId,
        branchId: branchId,
      );

      final String? orderId = await iFireStoreDbCrudService.saveDocument(
        data: order.toJson(),
        collectionPath: collectionPath,
        successTxt: 'Order Saved Successfully',
      );
      debugPrint(
          'OrderServiceFireStoreDataSourceImpl | saveOrder | orderId: $orderId');

      if (orderId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: OrderModel(id: orderId).toJson(),
          collectionPath: collectionPath,
          id: orderId,
        );
        return orderId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'OrderServiceFireStoreDataSourceImpl | saveOrder | Error saving Order: $e');
      return null;
    }
  }

  @override
  Future<bool> updateOrder({
    required OrderModel order,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String? orderId = order.id;

      if (orderId != null) {
        final String collectionPath = OrderFireStorePathConst.orderCollection(
          shopId: shopId,
          branchId: branchId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: order.toJson(),
          collectionPath: collectionPath,
          id: orderId,
          successTxt: 'Order updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'OrderServiceFireStoreDataSourceImpl | updateOrder | Error updating Order: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteOrder({
    required String orderId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = OrderFireStorePathConst.orderCollection(
        shopId: shopId,
        branchId: branchId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: orderId,
        successTxt: 'Order deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'OrderServiceFireStoreDataSourceImpl | deleteOrder | Error deleting Order: $e');
      return false;
    }
  }

  @override
  Future<OrderEntity?> getOrder({
    required String orderId,
    required String shopId,
    required String branchId,
  }) async {
    try {
      final String collectionPath = OrderFireStorePathConst.orderById(
        orderId: orderId,
        shopId: shopId,
        branchId: branchId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: orderId);

      return json != null ? OrderModel.fromJson(json) : null;
    } catch (e) {
      debugPrint('OrderServiceFireStoreDataSourceImpl | getOrder | error: $e');
      return null;
    }
  }

  @override
  Stream<List<OrderEntity>>? getStreamAllOrders({
    required String shopId,
    required String branchId,
  }) {
    try {
      final String collectionPath = OrderFireStorePathConst.orderCollection(
        shopId: shopId,
        branchId: branchId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => OrderModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'OrderServiceFireStoreDataSourceImpl | getStreamAllOrders | error: $e');
      return null;
    }
  }

// ----- Set FireStore Query Condition --------
  List<QueryParameter> getQueryParameters() => [
        QueryParameter(
          type: QueryType.orderBy,
          field: 'updatedAt',
          value: true,
        ),
        QueryParameter(
          type: QueryType.limit,
          field: 'limit',
          value: 20,
        ),
      ];
}
