import 'package:attendance/data/enums/attendance_status.dart';

import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:attendance/attendance.dart';

// Auto generate Attendance entity from json and to json
part 'attendance_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AttendanceEntity extends Equatable {
  // todo! create your required fields

  final String? id;

  @JsonKey(defaultValue: 0)
  final double? workingHours;

  final DateTime? createdAt;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? date;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? checkIn;

  @JsonKey(defaultValue: DateTime.timestamp)
  final DateTime? checkOut;

  final AttendanceStatus? attendanceStatus;

  const AttendanceEntity({
    this.id,
    this.workingHours,
    this.createdAt,
    this.date,
    this.checkIn,
    this.checkOut,
    this.attendanceStatus,
  });

  AttendanceEntity copyWith({
    String? id,
    double? workingHours,
    DateTime? createdAt,
    DateTime? date,
    DateTime? checkIn,
    DateTime? checkOut,
    AttendanceStatus? attendanceStatus,
  }) {
    return AttendanceEntity(
      id: id ?? this.id,
      workingHours: workingHours ?? this.workingHours,
      createdAt: createdAt ?? this.createdAt,
      date: date ?? this.date,
      checkIn: checkIn ?? this.checkIn,
      checkOut: checkOut ?? this.checkOut,
      attendanceStatus: attendanceStatus ?? this.attendanceStatus,
    );
  }

  factory AttendanceEntity.fromJson(Map<String, dynamic> json) =>
      _$AttendanceEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AttendanceEntityToJson(this);

  @override
  List<Object?> get props => [
        id,
        workingHours,
        createdAt,
        date,
        checkIn,
        checkOut,
        attendanceStatus,
      ];
}
