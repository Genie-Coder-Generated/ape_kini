import 'package:order/applications/data/models/order_delete_data.dart';
import 'package:order/applications/data/models/order_form_data.dart';
import 'package:order/domain/entities/order_entity.dart';

abstract class IOrderDataBuilder {
  /// Builds form data for saving or updating
  OrderFormData? buildFormData({
    required OrderEntity? orderEntity,
    required String? shopId,
    required String? branchId,
  });

  /// Builds delete request data
  OrderDeleteData? buildDeleteData({
    required String? orderId,
    required String? shopId,
    required String? branchId,
  });
}
