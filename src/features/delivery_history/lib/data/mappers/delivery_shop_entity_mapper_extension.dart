import 'package:delivery_history/data/models/delivery_shop_model.dart';
import 'package:delivery_history/domain/entities/delivery_shop_entity.dart';

extension DeliveryShopModelToEntity on DeliveryShopModel {
  DeliveryShopEntity toEntity() {
    return DeliveryShopEntity(
        shopId: shopId,
        name: name,
        phone: phone,
        location: location,
        address: address);
  }
}

extension DeliveryShopEntityToModel on DeliveryShopEntity {
  DeliveryShopModel toModel() {
    return DeliveryShopModel(
        shopId: shopId,
        name: name,
        phone: phone,
        location: location,
        address: address);
  }
}
