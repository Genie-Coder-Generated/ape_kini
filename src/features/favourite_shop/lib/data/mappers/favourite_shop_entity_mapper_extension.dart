import 'package:favourite_shop/data/models/favourite_shop_model.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';

extension FavouriteShopModelToEntity on FavouriteShopModel {
  FavouriteShopEntity toEntity() {
    return FavouriteShopEntity(
        totalDue: totalDue,
        id: id,
        shopId: shopId,
        imgUrl: imgUrl,
        shopName: shopName,
        rating: rating,
        isOpen: isOpen,
        addedAt: addedAt,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        shopAddress: shopAddress,
        contact: contact);
  }
}

extension FavouriteShopEntityToModel on FavouriteShopEntity {
  FavouriteShopModel toModel() {
    return FavouriteShopModel(
        totalDue: totalDue,
        id: id,
        shopId: shopId,
        imgUrl: imgUrl,
        shopName: shopName,
        rating: rating,
        isOpen: isOpen,
        addedAt: addedAt,
        updatedAt: updatedAt,
        shopCategory: shopCategory,
        shopAddress: shopAddress,
        contact: contact);
  }
}
