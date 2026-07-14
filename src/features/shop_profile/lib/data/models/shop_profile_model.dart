import 'package:shop/data/enums/seller_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
// import 'package:shop_profile/shop_profile.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ShopProfile entity from json and to json
part 'shop_profile_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopProfileModel extends ShopProfileEntity {
  const ShopProfileModel({
    super.shopId,
    super.gallery,
    super.id,
    super.logoUrl,
    super.coverImage,
    super.shopName,
    super.ratingCount,
    super.deliveryCharge,
    super.minimumOrder,
    super.rating,
    super.isOpen,
    super.isActive,
    super.updatedAt,
    super.shopCategory,
    super.address,
    super.sellerType,
    super.description,
  });

  factory ShopProfileModel.fromJson(Map<String, dynamic> json) =>
      _$ShopProfileModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShopProfileModelToJson(this);
}
