import 'package:json_annotation/json_annotation.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
// import 'package:product_category/product_category.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ProductCategory entity from json and to json
part 'product_category_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductCategoryModel extends ProductCategoryEntity {
  const ProductCategoryModel({
    super.categoryId,
    super.id,
    super.image,
    super.name,
    super.createdAt,
    super.updatedAt,
  });

  factory ProductCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ProductCategoryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductCategoryModelToJson(this);
}
