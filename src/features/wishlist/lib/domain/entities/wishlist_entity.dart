import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:wishlist/wishlist.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

// Auto generate Wishlist entity from json and to json
part 'wishlist_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WishlistEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? price;

  final DateTime? addedAt;

  final ProfileEntity? shop;

  final ProfileEntity? product;

  final WishlistType? wishlistType;

  const WishlistEntity({
    this.id,
    this.price,
    this.addedAt,
    this.shop,
    this.product,
    this.wishlistType,
  });

  WishlistEntity copyWith({
    String? id,
    double? price,
    DateTime? addedAt,
    ProfileEntity? shop,
    ProfileEntity? product,
    WishlistType? wishlistType,
  }) {
    return WishlistEntity(
      id: id ?? this.id,
      price: price ?? this.price,
      addedAt: addedAt ?? this.addedAt,
      shop: shop ?? this.shop,
      product: product ?? this.product,
      wishlistType: wishlistType ?? this.wishlistType,
    );
  }

  factory WishlistEntity.fromJson(Map<String, dynamic> json) =>
      _$WishlistEntityFromJson(json);

  Map<String, dynamic> toJson() => _$WishlistEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        price,
        addedAt,
        shop,
        product,
        wishlistType,
      ];
}
