import 'package:shift/data/enums/shift_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:shift/domain/entities/shift_entity.dart';
// import 'package:shift/shift.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Shift entity from json and to json
part 'shift_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class ShiftModel extends ShiftEntity {
  const ShiftModel({
    super.id,
    super.zone,
    super.totalDeliveries,
    super.totalEarnings,
    super.totalHours,
    super.shiftDate,
    super.startTime,
    super.endTime,
    super.createdAt,
    super.status,
  });

  factory ShiftModel.fromJson(Map<String, dynamic> json) =>
      _$ShiftModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$ShiftModelToJson(this);
}
