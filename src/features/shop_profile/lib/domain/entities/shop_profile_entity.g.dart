// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_profile_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopProfileEntity _$ShopProfileEntityFromJson(
  Map<String, dynamic> json,
) =>
    ShopProfileEntity(
      shopId: json['shopId'] as String?,
      gallery: json['gallery'] as List<String>?,
      id: json['id'] as String?,
      logoUrl: json['logoUrl'] as String?,
      coverImage: json['coverImage'] as String?,
      shopName: json['shopName'] as String?,
      ratingCount: json['ratingCount'] as int?,
      deliveryCharge: json['deliveryCharge'] as double?,
      minimumOrder: json['minimumOrder'] as double?,
      rating: json['rating'] as double?,
      isOpen: json['isOpen'] as bool?,
      isActive: json['isActive'] as bool?,
      updatedAt: json['updatedAt'] as DateTime?,
      shopCategory: json['shopCategory'] == null
          ? null
          : ShopCategoryEntity.fromJson(
              json['shopCategory'] as Map<String, dynamic>,
            ),
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      sellerType: json['sellerType'] as SellerType?,
      description: json['description'] as String?,
    );

Map<String, dynamic> _$ShopProfileEntityToJson(
  ShopProfileEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('shopId', instance.shopId);

  writeNotNull('gallery', instance.gallery);

  writeNotNull('id', instance.id);

  writeNotNull('logoUrl', instance.logoUrl);

  writeNotNull('coverImage', instance.coverImage);

  writeNotNull('shopName', instance.shopName);

  writeNotNull('ratingCount', instance.ratingCount);

  writeNotNull('deliveryCharge', instance.deliveryCharge);

  writeNotNull('minimumOrder', instance.minimumOrder);

  writeNotNull('rating', instance.rating);

  writeNotNull('isOpen', instance.isOpen);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('shopCategory', instance.shopCategory);

  writeNotNull('address', instance.address);

  writeNotNull('sellerType', instance.sellerType);

  writeNotNull('description', instance.description);

  return val;
}
