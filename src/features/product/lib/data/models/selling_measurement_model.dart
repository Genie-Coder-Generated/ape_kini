import 'package:measurement/data/enums/measurement_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:product/domain/entities/selling_measurement_entity.dart';
// import 'package:product/product.dart';

import 'package:product/domain/entities/selling_unit_entity.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Product entity from json and to json
part 'selling_measurement_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class SellingMeasurementModel extends SellingMeasurementEntity {
  const SellingMeasurementModel({
    super.sellingUnits,
    super.id,
    super.createdAt,
    super.updatedAt,
    super.name,
    super.description,
    super.defaultUnitId,
    super.baseUnitId,
  });

  factory SellingMeasurementModel.fromJson(Map<String, dynamic> json) =>
      _$SellingMeasurementModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$SellingMeasurementModelToJson(this);
}
