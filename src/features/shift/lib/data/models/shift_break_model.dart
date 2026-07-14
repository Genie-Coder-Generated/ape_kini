import 'package:json_annotation/json_annotation.dart';
import 'package:shift/domain/entities/shift_break_entity.dart';
// import 'package:shift/shift.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shift entity from json and to json
part 'shift_break_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShiftBreakModel extends ShiftBreakEntity {
  const ShiftBreakModel({
    super.reason,
    super.duration,
    super.breakStart,
    super.breakEnd,
  });

  factory ShiftBreakModel.fromJson(Map<String, dynamic> json) =>
      _$ShiftBreakModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShiftBreakModelToJson(this);
}
