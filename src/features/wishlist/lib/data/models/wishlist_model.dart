import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
// import 'package:wishlist/wishlist.dart';

import 'package:common/domain/entities/profile_entity.dart';

import 'package:common/domain/entities/profile_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Wishlist entity from json and to json
part 'wishlist_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class WishlistModel extends WishlistEntity {
  const WishlistModel({
    super.id,
    super.price,
    super.addedAt,
    super.shop,
    super.product,
    super.wishlistType,
  });

  factory WishlistModel.fromJson(Map<String, dynamic> json) =>
      _$WishlistModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$WishlistModelToJson(this);
}
