import 'package:order_item/data/models/order_item_model.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';

abstract class IOrderItemServiceFireStoreDataSource {
  Future<String?> saveOrderItem({
    required OrderItemModel orderItem,
    required String shopId,
    required String branchId,
    required String orderId,
  });

  Future<bool> updateOrderItem({
    required OrderItemModel orderItem,
    required String shopId,
    required String branchId,
    required String orderId,
  });

  Future<bool> deleteOrderItem({
    required String orderItemId,
    required String shopId,
    required String branchId,
    required String orderId,
  });

  Future<OrderItemEntity?> getOrderItem({
    required String orderItemId,
    required String shopId,
    required String branchId,
    required String orderId,
  });

  Stream<List<OrderItemEntity>>? getStreamAllOrderItems({
    required String shopId,
    required String branchId,
    required String orderId,
  });
}
