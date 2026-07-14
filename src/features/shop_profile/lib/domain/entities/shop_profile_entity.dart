import 'package:shop/data/enums/seller_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:shop_profile/shop_profile.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:common/domain/entities/address_entity.dart';

// Auto generate ShopProfile entity from json and to json
part 'shop_profile_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopProfileEntity extends Equatable {
  // todo! create your required fields

  final String? shopId;

  final List<String>? gallery;

  final String? id;

  final String? logoUrl;

  final String? coverImage;

  final String? shopName;

  @JsonKey(defaultValue: 0)
  final int? ratingCount;

  @JsonKey(defaultValue: 0)
  final double? deliveryCharge;

  @JsonKey(defaultValue: 0)
  final double? minimumOrder;

  @JsonKey(defaultValue: 0)
  final double? rating;

  @JsonKey(defaultValue: true)
  final bool? isOpen;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ShopCategoryEntity? shopCategory;

  final AddressEntity? address;

  final SellerType? sellerType;

  final String? description;

  const ShopProfileEntity({
    this.shopId,
    this.gallery,
    this.id,
    this.logoUrl,
    this.coverImage,
    this.shopName,
    this.ratingCount,
    this.deliveryCharge,
    this.minimumOrder,
    this.rating,
    this.isOpen,
    this.isActive,
    this.updatedAt,
    this.shopCategory,
    this.address,
    this.sellerType,
    this.description,
  });

  ShopProfileEntity copyWith({
    String? shopId,
    List<String>? gallery,
    String? id,
    String? logoUrl,
    String? coverImage,
    String? shopName,
    int? ratingCount,
    double? deliveryCharge,
    double? minimumOrder,
    double? rating,
    bool? isOpen,
    bool? isActive,
    DateTime? updatedAt,
    ShopCategoryEntity? shopCategory,
    AddressEntity? address,
    SellerType? sellerType,
    String? description,
  }) {
    return ShopProfileEntity(
      shopId: shopId ?? this.shopId,
      gallery: gallery ?? this.gallery,
      id: id ?? this.id,
      logoUrl: logoUrl ?? this.logoUrl,
      coverImage: coverImage ?? this.coverImage,
      shopName: shopName ?? this.shopName,
      ratingCount: ratingCount ?? this.ratingCount,
      deliveryCharge: deliveryCharge ?? this.deliveryCharge,
      minimumOrder: minimumOrder ?? this.minimumOrder,
      rating: rating ?? this.rating,
      isOpen: isOpen ?? this.isOpen,
      isActive: isActive ?? this.isActive,
      updatedAt: updatedAt ?? this.updatedAt,
      shopCategory: shopCategory ?? this.shopCategory,
      address: address ?? this.address,
      sellerType: sellerType ?? this.sellerType,
      description: description ?? this.description,
    );
  }

  ShopProfileEntity copyWithImageInfo({
    required ShopProfileEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      gallery: [fileResponseEntity?.imgUrl ?? ''],
      id: fileResponseEntity?.fileName,
      logoUrl: fileResponseEntity?.imgUrl,
      coverImage: fileResponseEntity?.imgUrl,
    );
  }

  factory ShopProfileEntity.fromJson(Map<String, dynamic> json) =>
      _$ShopProfileEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ShopProfileEntityToJson(this);

  @override
  List<Object?> get props => [
        shopId,
        gallery,
        id,
        logoUrl,
        coverImage,
        shopName,
        ratingCount,
        deliveryCharge,
        minimumOrder,
        rating,
        isOpen,
        isActive,
        updatedAt,
        shopCategory,
        address,
        sellerType,
        description,
      ];
}
