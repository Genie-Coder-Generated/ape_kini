import 'package:shop_category/data/enums/business_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
// import 'package:shop_category/shop_category.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ShopCategory entity from json and to json
part 'shop_category_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShopCategoryModel extends ShopCategoryEntity {
  const ShopCategoryModel({
    super.id,
    super.imgUrl,
    super.name,
    super.createdAt,
    super.updatedAt,
    super.businessType,
  });

  factory ShopCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ShopCategoryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShopCategoryModelToJson(this);
}
