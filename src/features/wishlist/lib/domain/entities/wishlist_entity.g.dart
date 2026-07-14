// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'wishlist_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

WishlistEntity _$WishlistEntityFromJson(
  Map<String, dynamic> json,
) =>
    WishlistEntity(
      id: json['id'] as String?,
      price: json['price'] as double?,
      addedAt: json['addedAt'] as DateTime?,
      shop: json['shop'] == null
          ? null
          : ProfileEntity.fromJson(
              json['shop'] as Map<String, dynamic>,
            ),
      product: json['product'] == null
          ? null
          : ProfileEntity.fromJson(
              json['product'] as Map<String, dynamic>,
            ),
      wishlistType: json['wishlistType'] as WishlistType?,
    );

Map<String, dynamic> _$WishlistEntityToJson(
  WishlistEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('price', instance.price);

  writeNotNull('addedAt', instance.addedAt);

  writeNotNull('shop', instance.shop);

  writeNotNull('product', instance.product);

  writeNotNull('wishlistType', instance.wishlistType);

  return val;
}
