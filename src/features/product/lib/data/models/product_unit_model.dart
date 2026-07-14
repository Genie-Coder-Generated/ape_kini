import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/product_unit_entity.dart';
// import 'package:product/product.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'product_unit_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ProductUnitModel extends ProductUnitEntity {
  const ProductUnitModel({
    super.conversionFactor,
    super.name,
  });

  factory ProductUnitModel.fromJson(Map<String, dynamic> json) =>
      _$ProductUnitModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ProductUnitModelToJson(this);
}
