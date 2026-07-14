import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:wishlist/domain/entities/wishlist_item_snapshot_entity.dart';
// import 'package:wishlist/wishlist.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Wishlist entity from json and to json
part 'wishlist_item_snapshot_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WishlistItemSnapshotModel extends WishlistItemSnapshotEntity {
  const WishlistItemSnapshotModel({
    super.itemId,
    super.imgUrl,
    super.name,
    super.price,
    super.itemType,
  });

  factory WishlistItemSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemSnapshotModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$WishlistItemSnapshotModelToJson(this);
}
