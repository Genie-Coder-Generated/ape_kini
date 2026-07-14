import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/discount_entity.dart';

import 'package:product/domain/entities/product_offer_entity.dart';

// Auto generate Product entity from json and to json
part 'selling_unit_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingUnitEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? unitPrice;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? updatedAt;

  final UnitEntity? unit;

  final DiscountEntity? discount;

  final ProductOfferEntity? productOffer;

  @JsonKey(defaultValue: true)
  final bool? isDefault;

  const SellingUnitEntity({
    this.id,
    this.unitPrice,
    this.createdAt,
    this.updatedAt,
    this.unit,
    this.discount,
    this.productOffer,
    this.isDefault,
  });

  SellingUnitEntity copyWith({
    String? id,
    double? unitPrice,
    DateTime? createdAt,
    DateTime? updatedAt,
    UnitEntity? unit,
    DiscountEntity? discount,
    ProductOfferEntity? productOffer,
    bool? isDefault,
  }) {
    return SellingUnitEntity(
      id: id ?? this.id,
      unitPrice: unitPrice ?? this.unitPrice,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      unit: unit ?? this.unit,
      discount: discount ?? this.discount,
      productOffer: productOffer ?? this.productOffer,
      isDefault: isDefault ?? this.isDefault,
    );
  }

  factory SellingUnitEntity.fromJson(Map<String, dynamic> json) =>
      _$SellingUnitEntityFromJson(json);

  Map<String, dynamic> toJson() => _$SellingUnitEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        unitPrice,
        createdAt,
        updatedAt,
        unit,
        discount,
        productOffer,
        isDefault,
      ];
}
