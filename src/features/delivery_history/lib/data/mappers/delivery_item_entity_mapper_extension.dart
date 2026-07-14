import 'package:delivery_history/data/models/delivery_item_model.dart';
import 'package:delivery_history/domain/entities/delivery_item_entity.dart';

extension DeliveryItemModelToEntity on DeliveryItemModel {
  DeliveryItemEntity toEntity() {
    return DeliveryItemEntity(
        productId: productId,
        productName: productName,
        unit: unit,
        quantity: quantity);
  }
}

extension DeliveryItemEntityToModel on DeliveryItemEntity {
  DeliveryItemModel toModel() {
    return DeliveryItemModel(
        productId: productId,
        productName: productName,
        unit: unit,
        quantity: quantity);
  }
}
