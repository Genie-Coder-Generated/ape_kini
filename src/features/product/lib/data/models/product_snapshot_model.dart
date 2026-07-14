import 'package:product/data/enums/product_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/product_snapshot_entity.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'product_snapshot_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductSnapshotModel extends ProductSnapshotEntity {
  const ProductSnapshotModel({
    super.productId,
    super.productImage,
    super.productName,
    super.brand,
    super.duration,
    super.variant,
    super.shopCategory,
    super.productCategory,
    super.productSubCategory,
    super.durationUnit,
    super.productType,
  });

  factory ProductSnapshotModel.fromJson(Map<String, dynamic> json) =>
      _$ProductSnapshotModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductSnapshotModelToJson(this);
}
