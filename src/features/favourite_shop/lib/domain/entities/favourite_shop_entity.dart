import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:favourite_shop/favourite_shop.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:shop/domain/entities/contact_entity.dart';

// Auto generate FavouriteShop entity from json and to json
part 'favourite_shop_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class FavouriteShopEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? totalDue;

  final String? id;

  final String? shopId;

  final String? imgUrl;

  final String? shopName;

  @JsonKey(defaultValue: 0)
  final double? rating;

  @JsonKey(defaultValue: true)
  final bool? isOpen;

  final DateTime? addedAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ShopCategoryEntity? shopCategory;

  final AddressEntity? shopAddress;

  final ContactEntity? contact;

  const FavouriteShopEntity({
    this.totalDue,
    this.id,
    this.shopId,
    this.imgUrl,
    this.shopName,
    this.rating,
    this.isOpen,
    this.addedAt,
    this.updatedAt,
    this.shopCategory,
    this.shopAddress,
    this.contact,
  });

  FavouriteShopEntity copyWith({
    double? totalDue,
    String? id,
    String? shopId,
    String? imgUrl,
    String? shopName,
    double? rating,
    bool? isOpen,
    DateTime? addedAt,
    DateTime? updatedAt,
    ShopCategoryEntity? shopCategory,
    AddressEntity? shopAddress,
    ContactEntity? contact,
  }) {
    return FavouriteShopEntity(
      totalDue: totalDue ?? this.totalDue,
      id: id ?? this.id,
      shopId: shopId ?? this.shopId,
      imgUrl: imgUrl ?? this.imgUrl,
      shopName: shopName ?? this.shopName,
      rating: rating ?? this.rating,
      isOpen: isOpen ?? this.isOpen,
      addedAt: addedAt ?? this.addedAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shopCategory: shopCategory ?? this.shopCategory,
      shopAddress: shopAddress ?? this.shopAddress,
      contact: contact ?? this.contact,
    );
  }

  FavouriteShopEntity copyWithImageInfo({
    required FavouriteShopEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      shopId: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory FavouriteShopEntity.fromJson(Map<String, dynamic> json) =>
      _$FavouriteShopEntityFromJson(json);

  Map<String, dynamic> toJson() => _$FavouriteShopEntityToJson(this);

  @override
  List<Object?> get props => [
        totalDue,
        id,
        shopId,
        imgUrl,
        shopName,
        rating,
        isOpen,
        addedAt,
        updatedAt,
        shopCategory,
        shopAddress,
        contact,
      ];
}
