import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/product_variant_entity.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/stock_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'product_variant_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductVariantModel extends ProductVariantEntity {
  const ProductVariantModel({
    super.images,
    super.color,
    super.id,
    super.name,
    super.description,
    super.size,
    super.extraPrice,
    super.isActive,
    super.stock,
  });

  factory ProductVariantModel.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductVariantModelToJson(this);
}
