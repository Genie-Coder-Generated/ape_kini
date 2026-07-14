import 'package:delivery_item/data/models/delivery_item_model.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';

extension DeliveryItemModelToEntity on DeliveryItemModel {
  DeliveryItemEntity toEntity() {
    return DeliveryItemEntity(
        orderId: orderId,
        orderItemId: orderItemId,
        id: id,
        deliveredQty: deliveredQty,
        isReturn: isReturn,
        product: product,
        selectedUnit: selectedUnit);
  }
}

extension DeliveryItemEntityToModel on DeliveryItemEntity {
  DeliveryItemModel toModel() {
    return DeliveryItemModel(
        orderId: orderId,
        orderItemId: orderItemId,
        id: id,
        deliveredQty: deliveredQty,
        isReturn: isReturn,
        product: product,
        selectedUnit: selectedUnit);
  }
}
