import 'package:product/data/enums/discount_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/discount_entity.dart';
// import 'package:product/product.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'discount_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class DiscountModel extends DiscountEntity {
  const DiscountModel({
    super.discountAmount,
    super.discountedPrice,
    super.minUnits,
    super.discountType,
  });

  factory DiscountModel.fromJson(Map<String, dynamic> json) =>
      _$DiscountModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$DiscountModelToJson(this);
}
