// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_item_snapshot_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistItemSnapshotModel _$WishlistItemSnapshotModelFromJson(
        Map<String, dynamic> json) =>
    WishlistItemSnapshotModel(
      itemId: json['itemId'] as String?,
      imgUrl: json['imgUrl'] as String?,
      name: json['name'] as String?,
      price: json['price'] as double?,
      itemType: json['itemType'] as WishlistType?,
    );

Map<String, dynamic> _$WishlistItemSnapshotModelToJson(
  WishlistItemSnapshotModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('itemId', instance.itemId);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('name', instance.name);

  writeNotNull('price', instance.price);

  writeNotNull('itemType', instance.itemType);

  return val;
}
