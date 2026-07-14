import 'package:wishlist/data/models/wishlist_model.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';

extension WishlistModelToEntity on WishlistModel {
  WishlistEntity toEntity() {
    return WishlistEntity(
        id: id,
        price: price,
        addedAt: addedAt,
        shop: shop,
        product: product,
        wishlistType: wishlistType);
  }
}

extension WishlistEntityToModel on WishlistEntity {
  WishlistModel toModel() {
    return WishlistModel(
        id: id,
        price: price,
        addedAt: addedAt,
        shop: shop,
        product: product,
        wishlistType: wishlistType);
  }
}
