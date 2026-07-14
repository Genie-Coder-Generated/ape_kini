import 'package:product/data/enums/discount_type.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:product/product.dart';

// Auto generate Product entity from json and to json
part 'discount_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DiscountEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: 0)
  final double? discountAmount;

  @JsonKey(defaultValue: 0)
  final double? discountedPrice;

  @JsonKey(defaultValue: 0)
  final int? minUnits;

  final DiscountType? discountType;

  const DiscountEntity({
    this.discountAmount,
    this.discountedPrice,
    this.minUnits,
    this.discountType,
  });

  DiscountEntity copyWith({
    double? discountAmount,
    double? discountedPrice,
    int? minUnits,
    DiscountType? discountType,
  }) {
    return DiscountEntity(
      discountAmount: discountAmount ?? this.discountAmount,
      discountedPrice: discountedPrice ?? this.discountedPrice,
      minUnits: minUnits ?? this.minUnits,
      discountType: discountType ?? this.discountType,
    );
  }

  factory DiscountEntity.fromJson(Map<String, dynamic> json) =>
      _$DiscountEntityFromJson(json);

  Map<String, dynamic> toJson() => _$DiscountEntityToJson(this);

  @override
  List<Object?> get props => [
        discountAmount,
        discountedPrice,
        minUnits,
        discountType,
      ];
}
