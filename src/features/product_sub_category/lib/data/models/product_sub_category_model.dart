import 'package:json_annotation/json_annotation.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
// import 'package:product_sub_category/product_sub_category.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate ProductSubCategory entity from json and to json
part 'product_sub_category_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductSubCategoryModel extends ProductSubCategoryEntity {
  const ProductSubCategoryModel({
    super.subCategoryId,
    super.id,
    super.image,
    super.name,
    super.createdAt,
    super.updatedAt,
  });

  factory ProductSubCategoryModel.fromJson(Map<String, dynamic> json) =>
      _$ProductSubCategoryModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductSubCategoryModelToJson(this);
}
