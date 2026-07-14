import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/data/models/order_item_list_query.dart';
import 'package:order_item/applications/data/models/order_item_query.dart';
import 'package:order_item/data/data_sources/fire_store_data_sources/i_data_sources/i_order_item_service_fire_store_data_source.dart';

import '../../data/models/order_item_model.dart';
import '../entities/order_item_entity.dart';
import 'i_repositories/i_order_item_repository.dart';

class OrderItemRepositoryFireStoreDataSourceImpl
    implements IOrderItemRepository {
  OrderItemRepositoryFireStoreDataSourceImpl(
      {required this.iOrderItemServiceFireStoreDataSource});

  final IOrderItemServiceFireStoreDataSource
      iOrderItemServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveOrderItem(
      OrderItemFormData orderItemFormData) async {
    try {
      OrderItemEntity orderItemEntity = orderItemFormData.orderItemEntity;
      final OrderItemModel orderItemModel =
          OrderItemModel.fromJson(orderItemEntity.toJson());

      final String shopId = orderItemFormData.shopId;

      final String branchId = orderItemFormData.branchId;

      final String orderId = orderItemFormData.orderId;

      final String? orderItemId =
          await iOrderItemServiceFireStoreDataSource.saveOrderItem(
        orderItem: orderItemModel,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      if (orderItemId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(orderItemId);
    } catch (e) {
      debugPrint(
          'OrderItemRepositoryFireStoreDataSourceImpl | saveOrderItem | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateOrderItem(
      OrderItemFormData orderItemFormData) async {
    try {
      OrderItemEntity orderItemEntity = orderItemFormData.orderItemEntity;
      final OrderItemModel orderItemModel =
          OrderItemModel.fromJson(orderItemEntity.toJson());

      final String shopId = orderItemFormData.shopId;

      final String branchId = orderItemFormData.branchId;

      final String orderId = orderItemFormData.orderId;

      bool isUpdated =
          await iOrderItemServiceFireStoreDataSource.updateOrderItem(
        orderItem: orderItemModel,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'OrderItemRepositoryFireStoreDataSourceImpl | updateOrderItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteOrderItem(
      OrderItemDeleteData orderItemDeleteData) async {
    try {
      String orderItemId = orderItemDeleteData.orderItemId;

      String shopId = orderItemDeleteData.shopId;

      String branchId = orderItemDeleteData.branchId;

      String orderId = orderItemDeleteData.orderId;

      bool hasDeleted =
          await iOrderItemServiceFireStoreDataSource.deleteOrderItem(
        orderItemId: orderItemId,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'OrderItemRepositoryFireStoreDataSourceImpl | deleteOrderItem | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, OrderItemEntity>> getOrderItem(
      OrderItemQuery orderItemQuery) async {
    try {
      final String? orderItemId = orderItemQuery.orderItemId;

      final String? shopId = orderItemQuery.shopId;

      final String? branchId = orderItemQuery.branchId;

      final String? orderId = orderItemQuery.orderId;

      if (orderItemId == null ||
          shopId == null ||
          branchId == null ||
          orderId == null) {
        return const Left<FireStoreDbFailure, OrderItemEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final OrderItemEntity? orderItem =
          await iOrderItemServiceFireStoreDataSource.getOrderItem(
        orderItemId: orderItemId,
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      );

      if (orderItem == null) {
        return const Left<DbFailure, OrderItemEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, OrderItemEntity>(orderItem);
    } catch (e) {
      debugPrint(
          'OrderItemRepositoryFireStoreDataSourceImpl | getOrderItem | error: $e');
      return const Left<DbFailure, OrderItemEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<OrderItemEntity>>> getStreamAllOrderItems(
      OrderItemListQuery orderItemListQuery) {
    try {
      final String? shopId = orderItemListQuery.shopId;

      final String? branchId = orderItemListQuery.branchId;

      final String? orderId = orderItemListQuery.orderId;

      if (shopId == null || branchId == null || orderId == null) {
        return none();
      }

      return optionOf<Stream<List<OrderItemEntity>>>(
          iOrderItemServiceFireStoreDataSource.getStreamAllOrderItems(
        shopId: shopId,
        branchId: branchId,
        orderId: orderId,
      ));
    } catch (e) {
      debugPrint(
          'OrderItemRepositoryFireStoreDataSourceImpl | getStreamAllOrderItems | error: $e');
      return none();
    }
  }
}
