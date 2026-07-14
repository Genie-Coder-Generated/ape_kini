import 'package:product/data/enums/product_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/product_entity.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:product/domain/entities/selling_measurement_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'product_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductModel extends ProductEntity {
  const ProductModel({
    super.productVariants,
    super.sellingMeasurements,
    super.id,
    super.imgUrl,
    super.name,
    super.barCode,
    super.brand,
    super.vat,
    super.duration,
    super.ratingCount,
    super.rating,
    super.isActive,
    super.isFeatured,
    super.createdAt,
    super.updatedAt,
    super.shopCategory,
    super.productCategory,
    super.durationUnit,
    super.sellingUnit,
    super.productType,
    super.description,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) =>
      _$ProductModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductModelToJson(this);
}
