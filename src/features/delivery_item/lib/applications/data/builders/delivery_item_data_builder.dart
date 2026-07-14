import 'package:delivery_item/applications/data/models/delivery_item_delete_data.dart';
import 'package:delivery_item/applications/data/models/delivery_item_form_data.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

import 'i_builder/i_delivery_item_data_builder.dart';

class DeliveryItemDataBuilder implements IDeliveryItemDataBuilder {
  const DeliveryItemDataBuilder();

  @override
  DeliveryItemFormData? buildFormData({
    required DeliveryItemEntity? deliveryItemEntity,
    required String? shopId,
    required String? branchId,
    required String? deliveryId,
  }) {
    if (deliveryItemEntity == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        deliveryId == null ||
        deliveryId.isEmpty) {
      return null;
    }

    return DeliveryItemFormData(
      deliveryItemEntity: deliveryItemEntity,
      shopId: shopId,
      branchId: branchId,
      deliveryId: deliveryId,
    );
  }

  @override
  DeliveryItemDeleteData? buildDeleteData({
    required String? deliveryItemId,
    required String? shopId,
    required String? branchId,
    required String? deliveryId,
  }) {
    if (deliveryItemId == null ||
        shopId == null ||
        shopId.isEmpty ||
        branchId == null ||
        branchId.isEmpty ||
        deliveryId == null ||
        deliveryId.isEmpty) {
      return null;
    }

    return DeliveryItemDeleteData(
      deliveryItemId: deliveryItemId,
      shopId: shopId,
      branchId: branchId,
      deliveryId: deliveryId,
    );
  }
}
