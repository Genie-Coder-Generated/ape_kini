import 'package:product/data/enums/product_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/product_variant_entity.dart';

import 'package:product/domain/entities/selling_measurement_entity.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:product_category/domain/entities/product_category_entity.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

// Auto generate Product entity from json and to json
part 'product_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductEntity extends Equatable {
  // todo! create your required fields

  final List<ProductVariantEntity>? productVariants;

  final List<SellingMeasurementEntity>? sellingMeasurements;

  final String? id;

  final String? imgUrl;

  final String? name;

  final String? barCode;

  final String? brand;

  @JsonKey(defaultValue: 0)
  final double? vat;

  @JsonKey(defaultValue: 0)
  final int? duration;

  @JsonKey(defaultValue: 0)
  final int? ratingCount;

  @JsonKey(defaultValue: 0)
  final double? rating;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  @JsonKey(defaultValue: true)
  final bool? isFeatured;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final ShopCategoryEntity? shopCategory;

  final ProductCategoryEntity? productCategory;

  final UnitEntity? durationUnit;

  final SellingUnitEntity? sellingUnit;

  final ProductType? productType;

  final String? description;

  const ProductEntity({
    this.productVariants,
    this.sellingMeasurements,
    this.id,
    this.imgUrl,
    this.name,
    this.barCode,
    this.brand,
    this.vat,
    this.duration,
    this.ratingCount,
    this.rating,
    this.isActive,
    this.isFeatured,
    this.createdAt,
    this.updatedAt,
    this.shopCategory,
    this.productCategory,
    this.durationUnit,
    this.sellingUnit,
    this.productType,
    this.description,
  });

  ProductEntity copyWith({
    List<ProductVariantEntity>? productVariants,
    List<SellingMeasurementEntity>? sellingMeasurements,
    String? id,
    String? imgUrl,
    String? name,
    String? barCode,
    String? brand,
    double? vat,
    int? duration,
    int? ratingCount,
    double? rating,
    bool? isActive,
    bool? isFeatured,
    DateTime? createdAt,
    DateTime? updatedAt,
    ShopCategoryEntity? shopCategory,
    ProductCategoryEntity? productCategory,
    UnitEntity? durationUnit,
    SellingUnitEntity? sellingUnit,
    ProductType? productType,
    String? description,
  }) {
    return ProductEntity(
      productVariants: productVariants ?? this.productVariants,
      sellingMeasurements: sellingMeasurements ?? this.sellingMeasurements,
      id: id ?? this.id,
      imgUrl: imgUrl ?? this.imgUrl,
      name: name ?? this.name,
      barCode: barCode ?? this.barCode,
      brand: brand ?? this.brand,
      vat: vat ?? this.vat,
      duration: duration ?? this.duration,
      ratingCount: ratingCount ?? this.ratingCount,
      rating: rating ?? this.rating,
      isActive: isActive ?? this.isActive,
      isFeatured: isFeatured ?? this.isFeatured,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      shopCategory: shopCategory ?? this.shopCategory,
      productCategory: productCategory ?? this.productCategory,
      durationUnit: durationUnit ?? this.durationUnit,
      sellingUnit: sellingUnit ?? this.sellingUnit,
      productType: productType ?? this.productType,
      description: description ?? this.description,
    );
  }

  ProductEntity copyWithImageInfo({
    required ProductEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      id: fileResponseEntity?.fileName,
      imgUrl: fileResponseEntity?.imgUrl,
    );
  }

  factory ProductEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductEntityToJson(this);

  @override
  List<Object?> get props => [
        productVariants,
        sellingMeasurements,
        id,
        imgUrl,
        name,
        barCode,
        brand,
        vat,
        duration,
        ratingCount,
        rating,
        isActive,
        isFeatured,
        createdAt,
        updatedAt,
        shopCategory,
        productCategory,
        durationUnit,
        sellingUnit,
        productType,
        description,
      ];
}
