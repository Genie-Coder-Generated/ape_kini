import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';

import 'i_builder/i_order_item_data_builder.dart';

class OrderItemDataBuilder implements IOrderItemDataBuilder {
  const OrderItemDataBuilder();

  @override
  OrderItemFormData? buildFormData({
    required OrderItemEntity? orderItemEntity,
    required String? shopId,
    required String? branchId,
    required String? orderId,
  }) {
    if (orderItemEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        orderId == null ||
        orderId.isEmpty) {
      return null;
    }

    return OrderItemFormData(
      orderItemEntity: orderItemEntity,
      shopId: shopId,
      branchId: branchId,
      orderId: orderId,
    );
  }

  @override
  OrderItemDeleteData? buildDeleteData({
    required String? orderItemId,
    required String? shopId,
    required String? branchId,
    required String? orderId,
  }) {
    if (orderItemId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        orderId == null ||
        orderId.isEmpty) {
      return null;
    }

    return OrderItemDeleteData(
      orderItemId: orderItemId,
      shopId: shopId,
      branchId: branchId,
      orderId: orderId,
    );
  }
}
