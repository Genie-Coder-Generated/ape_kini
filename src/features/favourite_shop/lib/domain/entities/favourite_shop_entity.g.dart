// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'favourite_shop_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

FavouriteShopEntity _$FavouriteShopEntityFromJson(
  Map<String, dynamic> json,
) =>
    FavouriteShopEntity(
      totalDue: json['totalDue'] as double?,
      id: json['id'] as String?,
      shopId: json['shopId'] as String?,
      imgUrl: json['imgUrl'] as String?,
      shopName: json['shopName'] as String?,
      rating: json['rating'] as double?,
      isOpen: json['isOpen'] as bool?,
      addedAt: json['addedAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      shopCategory: json['shopCategory'] == null
          ? null
          : ShopCategoryEntity.fromJson(
              json['shopCategory'] as Map<String, dynamic>,
            ),
      shopAddress: json['shopAddress'] == null
          ? null
          : AddressEntity.fromJson(
              json['shopAddress'] as Map<String, dynamic>,
            ),
      contact: json['contact'] == null
          ? null
          : ContactEntity.fromJson(
              json['contact'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$FavouriteShopEntityToJson(
  FavouriteShopEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('totalDue', instance.totalDue);

  writeNotNull('id', instance.id);

  writeNotNull('shopId', instance.shopId);

  writeNotNull('imgUrl', instance.imgUrl);

  writeNotNull('shopName', instance.shopName);

  writeNotNull('rating', instance.rating);

  writeNotNull('isOpen', instance.isOpen);

  writeNotNull('addedAt', instance.addedAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('shopCategory', instance.shopCategory);

  writeNotNull('shopAddress', instance.shopAddress);

  writeNotNull('contact', instance.contact);

  return val;
}
