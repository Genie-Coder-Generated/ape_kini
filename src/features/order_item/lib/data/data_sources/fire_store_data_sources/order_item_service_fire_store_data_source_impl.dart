import 'package:data_parser/extensions/json_parsers/stream_extensions.dart';
import 'package:firestore_db_impl/data/enums/query_type.dart';
import 'package:firestore_db_impl/data/modlels/query_parameter.dart';
import 'package:firestore_db_impl/firestore_db_impl.dart';
import 'package:flutter/foundation.dart';
import 'package:order_item/constants/order_item_fire_store_path_const.dart';
import 'i_data_sources/i_order_item_service_fire_store_data_source.dart';

import '../../../domain/entities/order_item_entity.dart';
import '../../models/order_item_model.dart';

class OrderItemServiceFireStoreDataSourceImpl
    implements IOrderItemServiceFireStoreDataSource {
  OrderItemServiceFireStoreDataSourceImpl(
      {required this.iFireStoreDbCrudService});

  final IFireStoreDbCrudService iFireStoreDbCrudService;

  @override
  Future<String?> saveOrderItem({
    required OrderItemModel orderItem,
    required String shopId,
    required String branchId,
    required String orderId,
  }) async {
    try {
      final String collectionPath =
          OrderItemFireStorePathConst.orderItemCollection(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      final String? orderItemId = await iFireStoreDbCrudService.saveDocument(
        data: orderItem.toJson(),
        collectionPath: collectionPath,
        successTxt: 'OrderItem Saved Successfully',
      );
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | saveOrderItem | orderItemId: $orderItemId');

      if (orderItemId != null) {
        iFireStoreDbCrudService.updateDocument(
          data: OrderItemModel(id: orderItemId).toJson(),
          collectionPath: collectionPath,
          id: orderItemId,
        );
        return orderItemId;
      }
      return null;
    } catch (e) {
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | saveOrderItem | Error saving OrderItem: $e');
      return null;
    }
  }

  @override
  Future<bool> updateOrderItem({
    required OrderItemModel orderItem,
    required String shopId,
    required String branchId,
    required String orderId,
  }) async {
    try {
      final String? orderItemId = orderItem.id;

      if (orderItemId != null) {
        final String collectionPath =
            OrderItemFireStorePathConst.orderItemCollection(
          shopId: shopId,
          branchId: branchId,
          orderId: orderId,
        );

        return await iFireStoreDbCrudService.updateDocument(
          data: orderItem.toJson(),
          collectionPath: collectionPath,
          id: orderItemId,
          successTxt: 'OrderItem updated successfully',
        );
      }
      return false;
    } catch (e) {
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | updateOrderItem | Error updating OrderItem: $e');
      return false;
    }
  }

  @override
  Future<bool> deleteOrderItem({
    required String orderItemId,
    required String shopId,
    required String branchId,
    required String orderId,
  }) async {
    try {
      final String collectionPath =
          OrderItemFireStorePathConst.orderItemCollection(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      return await iFireStoreDbCrudService.removeDocument(
        collectionPath: collectionPath,
        id: orderItemId,
        successTxt: 'OrderItem deleted successfully',
      );
    } catch (e) {
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | deleteOrderItem | Error deleting OrderItem: $e');
      return false;
    }
  }

  @override
  Future<OrderItemEntity?> getOrderItem({
    required String orderItemId,
    required String shopId,
    required String branchId,
    required String orderId,
  }) async {
    try {
      final String collectionPath = OrderItemFireStorePathConst.orderItemById(
        orderItemId: orderItemId,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      final Map<String, dynamic>? json = await iFireStoreDbCrudService
          .getDocumentById(collectionPath: collectionPath, id: orderItemId);

      return json != null ? OrderItemModel.fromJson(json) : null;
    } catch (e) {
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | getOrderItem | error: $e');
      return null;
    }
  }

  @override
  Stream<List<OrderItemEntity>>? getStreamAllOrderItems({
    required String shopId,
    required String branchId,
    required String orderId,
  }) {
    try {
      final String collectionPath =
          OrderItemFireStorePathConst.orderItemCollection(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      List<QueryParameter> queryParameters = getQueryParameters();

      return iFireStoreDbCrudService
          .getStreamAllDocuments(
            collectionPath: collectionPath,
            queryParameters: queryParameters,
          )
          .mapToNonNullableModelStream((json) => OrderItemModel.fromJson(json));
    } catch (e) {
      debugPrint(
          'OrderItemServiceFireStoreDataSourceImpl | getStreamAllOrderItems | error: $e');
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
