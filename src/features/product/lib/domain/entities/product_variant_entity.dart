import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/stock_entity.dart';

// Auto generate Product entity from json and to json
part 'product_variant_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductVariantEntity extends Equatable {
  // todo! create your required fields

  final List<String>? images;

  final String? color;

  final String? id;

  final String? name;

  final String? description;

  final String? size;

  @JsonKey(defaultValue: 0)
  final double? extraPrice;

  @JsonKey(defaultValue: true)
  final bool? isActive;

  final StockEntity? stock;

  const ProductVariantEntity({
    this.images,
    this.color,
    this.id,
    this.name,
    this.description,
    this.size,
    this.extraPrice,
    this.isActive,
    this.stock,
  });

  ProductVariantEntity copyWith({
    List<String>? images,
    String? color,
    String? id,
    String? name,
    String? description,
    String? size,
    double? extraPrice,
    bool? isActive,
    StockEntity? stock,
  }) {
    return ProductVariantEntity(
      images: images ?? this.images,
      color: color ?? this.color,
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      size: size ?? this.size,
      extraPrice: extraPrice ?? this.extraPrice,
      isActive: isActive ?? this.isActive,
      stock: stock ?? this.stock,
    );
  }

  ProductVariantEntity copyWithImageInfo({
    required ProductVariantEntity entity,
    FileResponseEntity? fileResponseEntity,
  }) {
    return entity.copyWith(
      images: [fileResponseEntity?.imgUrl ?? ''],
      id: fileResponseEntity?.fileName,
    );
  }

  factory ProductVariantEntity.fromJson(Map<String, dynamic> json) =>
      _$ProductVariantEntityFromJson(json);

  Map<String, dynamic> toJson() => _$ProductVariantEntityToJson(this);

  @override
  List<Object?> get props => [
        images,
        color,
        id,
        name,
        description,
        size,
        extraPrice,
        isActive,
        stock,
      ];
}
