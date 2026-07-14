import 'package:json_annotation/json_annotation.dart';
import 'package:unit/domain/entities/unit_entity.dart';
// import 'package:unit/unit.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Unit entity from json and to json
part 'unit_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class UnitModel extends UnitEntity {
  const UnitModel({
    super.unitId,
    super.unitName,
    super.shortName,
    super.conversionFactor,
    super.createdAt,
    super.updatedAt,
  });

  factory UnitModel.fromJson(Map<String, dynamic> json) =>
      _$UnitModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$UnitModelToJson(this);
}
