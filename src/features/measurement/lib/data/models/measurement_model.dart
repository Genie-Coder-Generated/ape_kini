import 'package:measurement/data/enums/measurement_type.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:measurement/domain/entities/measurement_entity.dart';
// import 'package:measurement/measurement.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Measurement entity from json and to json
part 'measurement_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class MeasurementModel extends MeasurementEntity {
  const MeasurementModel({
    super.id,
    super.baseUnit,
    super.createdAt,
    super.updatedAt,
    super.name,
    super.description,
  });

  factory MeasurementModel.fromJson(Map<String, dynamic> json) =>
      _$MeasurementModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$MeasurementModelToJson(this);
}
