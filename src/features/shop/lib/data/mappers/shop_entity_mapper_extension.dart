import 'package:shop/data/models/shop_model.dart';
import 'package:shop/domain/entities/shop_entity.dart';

extension ShopModelToEntity on ShopModel {
  ShopEntity toEntity() {
    return ShopEntity(
        ownerId: ownerId,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        contact: contact,
        address: address,
        publicProfile: publicProfile,
        businessSettings: businessSettings,
        systemStatus: systemStatus,
        currentSubscription: currentSubscription,
        accessControl: accessControl,
        shopMetrics: shopMetrics);
  }
}

extension ShopEntityToModel on ShopEntity {
  ShopModel toModel() {
    return ShopModel(
        ownerId: ownerId,
        id: id,
        createdAt: createdAt,
        updatedAt: updatedAt,
        contact: contact,
        address: address,
        publicProfile: publicProfile,
        businessSettings: businessSettings,
        systemStatus: systemStatus,
        currentSubscription: currentSubscription,
        accessControl: accessControl,
        shopMetrics: shopMetrics);
  }
}
