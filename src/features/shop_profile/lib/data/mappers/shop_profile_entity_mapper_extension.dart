import 'package:shop_profile/data/models/shop_profile_model.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';

extension ShopProfileModelToEntity on ShopProfileModel {
  ShopProfileEntity toEntity() {
    return ShopProfileEntity(
        shopId: shopId,
        gallery: gallery,
        id: id,
        logoUrl: logoUrl,
        coverImage: coverImage,
        shopName: shopName,
        ratingCount: ratingCount,
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        rating: rating,
        isOpen: isOpen,
        isActive: isActive,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        address: address,
        sellerType: sellerType,
        description: description);
  }
}

extension ShopProfileEntityToModel on ShopProfileEntity {
  ShopProfileModel toModel() {
    return ShopProfileModel(
        shopId: shopId,
        gallery: gallery,
        id: id,
        logoUrl: logoUrl,
        coverImage: coverImage,
        shopName: shopName,
        ratingCount: ratingCount,
        deliveryCharge: deliveryCharge,
        minimumOrder: minimumOrder,
        rating: rating,
        isOpen: isOpen,
        isActive: isActive,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        address: address,
        sellerType: sellerType,
        description: description);
  }
}
