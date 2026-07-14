import 'package:wishlist/data/models/wishlist_item_snapshot_model.dart';
import 'package:wishlist/domain/entities/wishlist_item_snapshot_entity.dart';

extension WishlistItemSnapshotModelToEntity on WishlistItemSnapshotModel {
  WishlistItemSnapshotEntity toEntity() {
    return WishlistItemSnapshotEntity(
        itemId: itemId,
        imgUrl: imgUrl,
        name: name,
        price: price,
        itemType: itemType);
  }
}

extension WishlistItemSnapshotEntityToModel on WishlistItemSnapshotEntity {
  WishlistItemSnapshotModel toModel() {
    return WishlistItemSnapshotModel(
        itemId: itemId,
        imgUrl: imgUrl,
        name: name,
        price: price,
        itemType: itemType);
  }
}
