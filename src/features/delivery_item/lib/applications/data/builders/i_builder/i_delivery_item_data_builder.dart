import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

abstract class IDeliveryItemDataBuilder {
  /// Builds form data for saving or updating
  DeliveryItemFormData? buildFormData({
    required DeliveryItemEntity? deliveryItemEntity,
    required String? shopId,
    required String? branchId,
    required String? deliveryId,
  });

  /// Builds delete request data
  DeliveryItemDeleteData? buildDeleteData({
    required String? deliveryItemId,
    required String? shopId,
    required String? branchId,
    required String? deliveryId,
  });
}
