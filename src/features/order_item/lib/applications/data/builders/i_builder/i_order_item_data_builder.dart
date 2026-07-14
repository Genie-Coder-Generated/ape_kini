import 'package:order_item/applications/data/models/order_item_delete_data.dart';
import 'package:order_item/applications/data/models/order_item_form_data.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';

abstract class IOrderItemDataBuilder {
  /// Builds form data for saving or updating
  OrderItemFormData? buildFormData({
    required OrderItemEntity? orderItemEntity,
    required String? shopId,
    required String? branchId,
    required String? orderId,
  });

  /// Builds delete request data
  OrderItemDeleteData? buildDeleteData({
    required String? orderItemId,
    required String? shopId,
    required String? branchId,
    required String? orderId,
  });
}
