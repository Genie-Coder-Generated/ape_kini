import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/domain/entities/order_entity.dart';

import 'i_builder/i_order_data_builder.dart';

class OrderDataBuilder implements IOrderDataBuilder {
  const OrderDataBuilder();

  @override
  OrderFormData? buildFormData({
    required OrderEntity? orderEntity,
    required String? shopId,
    required String? branchId,
  }) {
    if (orderEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return OrderFormData(
      orderEntity: orderEntity,
      shopId: shopId,
      branchId: branchId,
    );
  }

  @override
  OrderDeleteData? buildDeleteData({
    required String? orderId,
    required String? shopId,
    required String? branchId,
  }) {
    if (orderId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty) {
      return null;
    }

    return OrderDeleteData(
      orderId: orderId,
      shopId: shopId,
      branchId: branchId,
    );
  }
}
