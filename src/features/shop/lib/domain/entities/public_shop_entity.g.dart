// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'public_shop_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PublicShopEntity _$PublicShopEntityFromJson(
  Map<String, dynamic> json,
) =>
    PublicShopEntity(
      gallery: json['gallery'] as List<String>?,
      shopId: json['shopId'] as String?,
      logoUrl: json['logoUrl'] as String?,
      bannerUrl: json['bannerUrl'] as String?,
      shopName: json['shopName'] as String?,
      ratingCount: json['ratingCount'] as int?,
      deliveryCharge: json['deliveryCharge'] as double?,
      minimumOrder: json['minimumOrder'] as double?,
      rating: json['rating'] as double?,
      location: json['location'] == null
          ? null
          : LocationEntity.fromJson(
              json['location'] as Map<String, dynamic>,
            ),
      openingTime: json['openingTime'] as DateTime?,
      closingTime: json['closingTime'] as DateTime?,
      shopCategory: json['shopCategory'] == null
          ? null
          : ShopCategoryEntity.fromJson(
              json['shopCategory'] as Map<String, dynamic>,
            ),
      address: json['address'] == null
          ? null
          : PublicAddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      contact: json['contact'] == null
          ? null
          : ContactEntity.fromJson(
              json['contact'] as Map<String, dynamic>,
            ),
      sellCapabilities: json['sellCapabilities'] == null
          ? null
          : SellCapabilitiesEntity.fromJson(
              json['sellCapabilities'] as Map<String, dynamic>,
            ),
      visibility: json['visibility'] as Visibility?,
      sellerType: json['sellerType'] as SellerType?,
      description: json['description'] as String?,
      tags: json['tags'] as List<String>?,
      isOpen: json['isOpen'] as bool?,
      isOnlineShop: json['isOnlineShop'] as bool?,
      isActive: json['isActive'] as bool?,
      isVerified: json['isVerified'] as bool?,
    );

Map<String, dynamic> _$PublicShopEntityToJson(
  PublicShopEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('gallery', instance.gallery);

  writeNotNull('shopId', instance.shopId);

  writeNotNull('logoUrl', instance.logoUrl);

  writeNotNull('bannerUrl', instance.bannerUrl);

  writeNotNull('shopName', instance.shopName);

  writeNotNull('ratingCount', instance.ratingCount);

  writeNotNull('deliveryCharge', instance.deliveryCharge);

  writeNotNull('minimumOrder', instance.minimumOrder);

  writeNotNull('rating', instance.rating);

  writeNotNull('location', instance.location);

  writeNotNull('openingTime', instance.openingTime);

  writeNotNull('closingTime', instance.closingTime);

  writeNotNull('shopCategory', instance.shopCategory);

  writeNotNull('address', instance.address);

  writeNotNull('contact', instance.contact);

  writeNotNull('sellCapabilities', instance.sellCapabilities);

  writeNotNull('visibility', instance.visibility);

  writeNotNull('sellerType', instance.sellerType);

  writeNotNull('description', instance.description);

  writeNotNull('tags', instance.tags);

  writeNotNull('isOpen', instance.isOpen);

  writeNotNull('isOnlineShop', instance.isOnlineShop);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('isVerified', instance.isVerified);

  return val;
}
