import 'package:dartz/dartz.dart';
import 'package:exception_type/exception_type.dart';
import 'package:flutter/foundation.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/data/models/order_list_query.dart';
import 'package:order/applications/data/models/order_query.dart';
import 'package:order/data/data_sources/fire_store_data_sources/i_data_sources/i_order_service_fire_store_data_source.dart';

import '../../data/models/order_model.dart';
import '../entities/order_entity.dart';
import 'i_repositories/i_order_repository.dart';

class OrderRepositoryFireStoreDataSourceImpl implements IOrderRepository {
  OrderRepositoryFireStoreDataSourceImpl(
      {required this.iOrderServiceFireStoreDataSource});

  final IOrderServiceFireStoreDataSource iOrderServiceFireStoreDataSource;

  @override
  Future<Either<IFailure, String>> saveOrder(
      OrderFormData orderFormData) async {
    try {
      OrderEntity orderEntity = orderFormData.orderEntity;
      final OrderModel orderModel = OrderModel.fromJson(orderEntity.toJson());

      final String shopId = orderFormData.shopId;

      final String branchId = orderFormData.branchId;

      final String? orderId = await iOrderServiceFireStoreDataSource.saveOrder(
        order: orderModel,
        shopId: shopId,
        branchId: branchId,
      );

      if (orderId == null) {
        return const Left<DbFailure, String>(
            DbFailure(DbFailureType.permissionDenied));
      }

      return Right<IFailure, String>(orderId);
    } catch (e) {
      debugPrint(
          'OrderRepositoryFireStoreDataSourceImpl | saveOrder | error: $e');
      return const Left<DbFailure, String>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> updateOrder(
      OrderFormData orderFormData) async {
    try {
      OrderEntity orderEntity = orderFormData.orderEntity;
      final OrderModel orderModel = OrderModel.fromJson(orderEntity.toJson());

      final String shopId = orderFormData.shopId;

      final String branchId = orderFormData.branchId;

      bool isUpdated = await iOrderServiceFireStoreDataSource.updateOrder(
        order: orderModel,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(isUpdated);
    } catch (e) {
      debugPrint(
          'OrderRepositoryFireStoreDataSourceImpl | updateOrder | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, bool>> deleteOrder(
      OrderDeleteData orderDeleteData) async {
    try {
      String orderId = orderDeleteData.orderId;

      String shopId = orderDeleteData.shopId;

      String branchId = orderDeleteData.branchId;

      bool hasDeleted = await iOrderServiceFireStoreDataSource.deleteOrder(
        orderId: orderId,
        shopId: shopId,
        branchId: branchId,
      );
      return Right<IFailure, bool>(hasDeleted);
    } catch (e) {
      debugPrint(
          'OrderRepositoryFireStoreDataSourceImpl | deleteOrder | error: $e');
      return const Left<DbFailure, bool>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Future<Either<IFailure, OrderEntity>> getOrder(OrderQuery orderQuery) async {
    try {
      final String? orderId = orderQuery.orderId;

      final String? shopId = orderQuery.shopId;

      final String? branchId = orderQuery.branchId;

      if (orderId == null || shopId == null || branchId == null) {
        return const Left<FireStoreDbFailure, OrderEntity>(
            FireStoreDbFailure(FireStoreDbFailureType.noReferenceFound));
      }
      final OrderEntity? order =
          await iOrderServiceFireStoreDataSource.getOrder(
        orderId: orderId,
        shopId: shopId,
        branchId: branchId,
      );

      if (order == null) {
        return const Left<DbFailure, OrderEntity>(
            DbFailure(DbFailureType.dataNotFound));
      }
      return Right<IFailure, OrderEntity>(order);
    } catch (e) {
      debugPrint(
          'OrderRepositoryFireStoreDataSourceImpl | getOrder | error: $e');
      return const Left<DbFailure, OrderEntity>(
          DbFailure(DbFailureType.dataParsingFailure));
    }
  }

  @override
  Option<Stream<List<OrderEntity>>> getStreamAllOrders(
      OrderListQuery orderListQuery) {
    try {
      final String? shopId = orderListQuery.shopId;

      final String? branchId = orderListQuery.branchId;

      if (shopId == null || branchId == null) {
        return none();
      }

      return optionOf<Stream<List<OrderEntity>>>(
          iOrderServiceFireStoreDataSource.getStreamAllOrders(
        shopId: shopId,
        branchId: branchId,
      ));
    } catch (e) {
      debugPrint(
          'OrderRepositoryFireStoreDataSourceImpl | getStreamAllOrders | error: $e');
      return none();
    }
  }
}
