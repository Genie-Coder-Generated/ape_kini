import 'package:json_annotation/json_annotation.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
// import 'package:favourite_shop/favourite_shop.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate FavouriteShop entity from json and to json
part 'favourite_shop_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class FavouriteShopModel extends FavouriteShopEntity {
  const FavouriteShopModel({
    super.totalDue,
    super.id,
    super.shopId,
    super.imgUrl,
    super.shopName,
    super.rating,
    super.isOpen,
    super.addedAt,
    super.updatedAt,
    super.shopCategory,
    super.shopAddress,
    super.contact,
  });

  factory FavouriteShopModel.fromJson(Map<String, dynamic> json) =>
      _$FavouriteShopModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$FavouriteShopModelToJson(this);
}
