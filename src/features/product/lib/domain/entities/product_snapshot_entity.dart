import 'package:product/data/enums/product_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

// Auto generate Product entity from json and to json
part 'product_snapshot_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductSnapshotEntity extends Equatable {
  // todo! create your required fields

  final String? productId;

  final String? productImage;

  final String? productName;

  final String? brand;

  @JsonKey(defaultValue: 0)
  final int? duration;

  final ProductVariantEntity? variant;

  final ShopCategoryEntity? shopCategory;

  final ProductCategoryEntity? productCategory;

  final ProductSubCategoryEntity? productSubCategory;

  final UnitEntity? durationUnit;

  final ProductType? productType;

  const ProductSnapshotEntity({
    this.productId,
    this.productImage,
    this.productName,
    this.brand,
    this.duration,
    this.variant,
    this.shopCategory,
    this.productCategory,
    this.productSubCategory,
    this.durationUnit,
    this.productType,
  });

  ProductSnapshotEntity copyWith({
    String? productId,
    String? productImage,
    String? productName,
    String? brand,
    int? duration,
    ProductVariantEntity? variant,
    ShopCategoryEntity? shopCategory,
    ProductCategoryEntity? productCategory,
    ProductSubCategoryEntity? productSubCategory,
    UnitEntity? durationUnit,
    ProductType? productType,
  }) {
    return ProductSnapshotEntity(
      productId: productId ?? this.productId,
      productImage: productImage ?? this.productImage,
      productName: productName ?? this.productName,
      brand: brand ?? this.brand,
      duration: duration ?? this.duration,
      variant: variant ?? this.variant,
      shopCategory: shopCategory ?? this.shopCategory,
      productCategory: productCategory ?? this.productCategory,
      productSubCategory: productSubCategory ?? this.productSubCategory,
      durationUnit: durationUnit ?? this.durationUnit,
      productType: productType ?? this.productType,
    );
  }

  ProductSnapshotEntity copyWithImageInfo({
    required ProductSnapshotEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      productId: fileResponseEntity?.fileName,
      productImage: fileResponseEntity?.imgUrl,
    );
  }

  factory ProductSnapshotEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductSnapshotEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductSnapshotEntityToJson(this);

  @override
  List<Object?> get props => [
        productId,
        productImage,
        productName,
        brand,
        duration,
        variant,
        shopCategory,
        productCategory,
        productSubCategory,
        durationUnit,
        productType,
      ];
}
