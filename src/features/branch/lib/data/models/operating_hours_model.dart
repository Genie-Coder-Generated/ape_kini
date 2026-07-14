import 'package:json_annotation/json_annotation.dart';
import 'package:branch/domain/entities/operating_hours_entity.dart';
// import 'package:branch/branch.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Branch entity from json and to json
part 'operating_hours_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class OperatingHoursModel extends OperatingHoursEntity {
  const OperatingHoursModel({
    super.day,
    super.openTime,
    super.closeTime,
    super.isClosed,
  });

  factory OperatingHoursModel.fromJson(Map<String, dynamic> json) =>
      _$OperatingHoursModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$OperatingHoursModelToJson(this);
}
