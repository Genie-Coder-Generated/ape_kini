import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:wishlist/wishlist.dart';

// Auto generate Wishlist entity from json and to json
part 'wishlist_item_snapshot_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WishlistItemSnapshotEntity extends Equatable {
  // todo! create your required fields

  final String? itemId;

  final String? imgUrl;

  final String? name;

  @JsonKey(defaultValue: 0)
  final double? price;

  final WishlistType? itemType;

  const WishlistItemSnapshotEntity({
    this.itemId,
    this.imgUrl,
    this.name,
    this.price,
    this.itemType,
  });

  WishlistItemSnapshotEntity copyWith({
    String? itemId,
    String? imgUrl,
    String? name,
    double? price,
    WishlistType? itemType,
  }) {
    return WishlistItemSnapshotEntity(
      itemId: itemId ?? this.itemId,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      price: price ?? this.price,
      itemType: itemType ?? this.itemType,
    );
  }

  WishlistItemSnapshotEntity copyWithImageInfo({
    required WishlistItemSnapshotEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      itemId: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory WishlistItemSnapshotEntity.fromJson(Map<String, dynamic> json) =>
      _$WishlistItemSnapshotEntityFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistItemSnapshotEntityToJson(this);

  @override
  List<Object?> get props => [
        itemId,
        imgUrl,
        name,
        price,
        itemType,
      ];
}
