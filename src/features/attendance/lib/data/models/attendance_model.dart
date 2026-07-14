import 'package:attendance/data/enums/attendance_status.dart';

import 'package:json_annotation/json_annotation.dart';
import 'package:attendance/domain/entities/attendance_entity.dart';
// import 'package:attendance/attendance.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Attendance entity from json and to json
part 'attendance_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AttendanceModel extends AttendanceEntity {
  const AttendanceModel({
    super.id,
    super.workingHours,
    super.createdAt,
    super.date,
    super.checkIn,
    super.checkOut,
    super.attendanceStatus,
  });

  factory AttendanceModel.fromJson(Map<String, dynamic> json) =>
      _$AttendanceModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AttendanceModelToJson(this);
}
