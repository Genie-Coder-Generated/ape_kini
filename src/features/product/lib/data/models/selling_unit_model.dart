import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/selling_unit_entity.dart';
// import 'package:product/product.dart';

import 'package:unit/domain/entities/unit_entity.dart';

import 'package:product/domain/entities/discount_entity.dart';

import 'package:product/domain/entities/product_offer_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'selling_unit_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingUnitModel extends SellingUnitEntity {
  const SellingUnitModel({
    super.id,
    super.unitPrice,
    super.createdAt,
    super.updatedAt,
    super.unit,
    super.discount,
    super.productOffer,
    super.isDefault,
  });

  factory SellingUnitModel.fromJson(Map<String, dynamic> json) =>
      _$SellingUnitModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellingUnitModelToJson(this);
}
