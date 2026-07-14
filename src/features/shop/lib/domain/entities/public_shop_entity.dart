import 'package:shop/data/enums/visibility.dart';

import 'package:shop/data/enums/seller_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop/shop.dart';

import 'package:location_reader/location_reader.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:shop/domain/entities/public_address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:shop/domain/entities/sell_capabilities_entity.dart';

// Auto generate Shop entity from json and to json
part 'public_shop_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PublicShopEntity extends Equatable {
  // todo! create your required fields

  final List<String>? gallery;

  final String? shopId;

  final String? logoUrl;

  final String? bannerUrl;

  final String? shopName;

  @JsonKey(defaultValue: 0)
  final int? ratingCount;

  @JsonKey(defaultValue: 0)
  final double? deliveryCharge;

  @JsonKey(defaultValue: 0)
  final double? minimumOrder;

  @JsonKey(defaultValue: 0)
  final double? rating;

  // _fromJsonGeoFirePoint
  // _toJsonGeoPoint
  // @JsonKey(fromJson: JsonGeoFirePointConverterUtils.fromJsonGeoFirePoint, toJson: JsonGeoFirePointConverterUtils.toJsonGeoPoint)

  final LocationEntity? location;

  final DateTime? openingTime;

  final DateTime? closingTime;

  final ShopCategoryEntity? shopCategory;

  final PublicAddressEntity? address;

  final ContactEntity? contact;

  final SellCapabilitiesEntity? sellCapabilities;

  final Visibility? visibility;

  final SellerType? sellerType;

  final String? description;

  final List<String>? tags;

  @JsonKey(defaultValue: true)
  final bool? isOpen;

  @JsonKey(defaultValue: true)
  final bool? isOnlineShop;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: true)
  final bool? isVerified;

  const PublicShopEntity({
    this.gallery,
    this.shopId,
    this.logoUrl,
    this.bannerUrl,
    this.shopName,
    this.ratingCount,
    this.deliveryCharge,
    this.minimumOrder,
    this.rating,
    this.location,
    this.openingTime,
    this.closingTime,
    this.shopCategory,
    this.address,
    this.contact,
    this.sellCapabilities,
    this.visibility,
    this.sellerType,
    this.description,
    this.tags,
    this.isOpen,
    this.isOnlineShop,
    this.isActive,
    this.isVerified,
  });

  PublicShopEntity copyWith({
    List<String>? gallery,
    String? shopId,
    String? logoUrl,
    String? bannerUrl,
    String? shopName,
    int? ratingCount,
    double? deliveryCharge,
    double? minimumOrder,
    double? rating,
    LocationEntity? location,
    DateTime? openingTime,
    DateTime? closingTime,
    ShopCategoryEntity? shopCategory,
    PublicAddressEntity? address,
    ContactEntity? contact,
    SellCapabilitiesEntity? sellCapabilities,
    Visibility? visibility,
    SellerType? sellerType,
    String? description,
    List<String>? tags,
    bool? isOpen,
    bool? isOnlineShop,
    bool? isActive,
    bool? isVerified,
  }) {
    return PublicShopEntity(
      gallery: gallery ?? this.gallery,
      shopId: shopId ?? this.shopId,
      logoUrl: logoUrl ?? this.logoUrl,
      bannerUrl: bannerUrl ?? this.bannerUrl,
      shopName: shopName ?? this.shopName,
      ratingCount: ratingCount ?? this.ratingCount,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      minimumOrder: minimumOrder ?? this.minimumOrder,
      rating: rating ?? this.rating,
      location: location ?? this.location,
      openingTime: openingTime ?? this.openingTime,
      closingTime: closingTime ?? this.closingTime,
      shopCategory: shopCategory ?? this.shopCategory,
      address: address ?? this.address,
      contact: contact ?? this.contact,
      sellCapabilities: sellCapabilities ?? this.sellCapabilities,
      visibility: visibility ?? this.visibility,
      sellerType: sellerType ?? this.sellerType,
      description: description ?? this.description,
      tags: tags ?? this.tags,
      isOpen: isOpen ?? this.isOpen,
      isOnlineShop: isOnlineShop ?? this.isOnlineShop,
      isActive: isActive ?? this.isActive,
      isVerified: isVerified ?? this.isVerified,
    );
  }

  PublicShopEntity copyWithImageInfo({
    required PublicShopEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      gallery: [fileResponseEntity?.imgUrl ?? ''],
      shopId: fileResponseEntity?.fileName,
      logoUrl: fileResponseEntity?.imgUrl,
      bannerUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory PublicShopEntity.fromJson(Map<String, dynamic> json) =>
      _$PublicShopEntityFromJson(json);

  Map<String, dynamic> toJson() => _$PublicShopEntityToJson(this);

  @override
  List<Object?> get props => [
        gallery,
        shopId,
        logoUrl,
        bannerUrl,
        shopName,
        ratingCount,
        deliveryCharge,
        minimumOrder,
        rating,
        location,
        openingTime,
        closingTime,
        shopCategory,
        address,
        contact,
        sellCapabilities,
        visibility,
        sellerType,
        description,
        tags,
        isOpen,
        isOnlineShop,
        isActive,
        isVerified,
      ];
}
