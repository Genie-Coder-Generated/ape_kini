import 'package:shop/data/enums/visibility.dart';

import 'package:shop/data/enums/seller_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:shop/domain/entities/public_shop_entity.dart';
// import 'package:shop/shop.dart';

import 'package:location_reader/location_reader.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:shop/domain/entities/public_address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:shop/domain/entities/sell_capabilities_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shop entity from json and to json
part 'public_shop_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class PublicShopModel extends PublicShopEntity {
  const PublicShopModel({
    super.gallery,
    super.shopId,
    super.logoUrl,
    super.bannerUrl,
    super.shopName,
    super.ratingCount,
    super.deliveryCharge,
    super.minimumOrder,
    super.rating,
    super.location,
    super.openingTime,
    super.closingTime,
    super.shopCategory,
    super.address,
    super.contact,
    super.sellCapabilities,
    super.visibility,
    super.sellerType,
    super.description,
    super.tags,
    super.isOpen,
    super.isOnlineShop,
    super.isActive,
    super.isVerified,
  });

  factory PublicShopModel.fromJson(Map<String, dynamic> json) =>
      _$PublicShopModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$PublicShopModelToJson(this);

  // static GeoFirePoint? _fromJsonGeoFirePoint(Map<String, dynamic> json) =>
  //     Location.fromJsonGeoFirePoint(json);

  // static GeoPoint? _fromJsonGeoPoint(GeoPoint? geoPoint) => geoPoint;

  // static dynamic _toJsonGeoPoint(GeoFirePoint? point) => point?.data;
}
