import 'package:order/data/models/order_model.dart';
import 'package:order/domain/entities/order_entity.dart';

abstract class IOrderServiceFireStoreDataSource {
  Future<String?> saveOrder({
    required OrderModel order,
    required String shopId,
    required String branchId,
  });

  Future<bool> updateOrder({
    required OrderModel order,
    required String shopId,
    required String branchId,
  });

  Future<bool> deleteOrder({
    required String orderId,
    required String shopId,
    required String branchId,
  });

  Future<OrderEntity?> getOrder({
    required String orderId,
    required String shopId,
    required String branchId,
  });

  Stream<List<OrderEntity>>? getStreamAllOrders({
    required String shopId,
    required String branchId,
  });
}
