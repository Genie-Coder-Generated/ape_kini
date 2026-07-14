import 'package:shop/data/models/public_shop_model.dart';
import 'package:shop/domain/entities/public_shop_entity.dart';

extension PublicShopModelToEntity on PublicShopModel {
  PublicShopEntity toEntity() {
    return PublicShopEntity(
        gallery: gallery,
        shopId: shopId,
        logoUrl: logoUrl,
        bannerUrl: bannerUrl,
        shopName: shopName,
        ratingCount: ratingCount,
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        rating: rating,
        location: location,
        openingTime: openingTime,
        closingTime: closingTime,
        shopCategory: shopCategory,
        address: address,
        contact: contact,
        sellCapabilities: sellCapabilities,
        visibility: visibility,
        sellerType: sellerType,
        description: description,
        tags: tags,
        isOpen: isOpen,
        isOnlineShop: isOnlineShop,
        isActive: isActive,
        isVerified: isVerified);
  }
}

extension PublicShopEntityToModel on PublicShopEntity {
  PublicShopModel toModel() {
    return PublicShopModel(
        gallery: gallery,
        shopId: shopId,
        logoUrl: logoUrl,
        bannerUrl: bannerUrl,
        shopName: shopName,
        ratingCount: ratingCount,
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        rating: rating,
        location: location,
        openingTime: openingTime,
        closingTime: closingTime,
        shopCategory: shopCategory,
        address: address,
        contact: contact,
        sellCapabilities: sellCapabilities,
        visibility: visibility,
        sellerType: sellerType,
        description: description,
        tags: tags,
        isOpen: isOpen,
        isOnlineShop: isOnlineShop,
        isActive: isActive,
        isVerified: isVerified);
  }
}
