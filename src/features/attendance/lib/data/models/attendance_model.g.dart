// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attendance_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AttendanceModel _$AttendanceModelFromJson(Map<String, dynamic> json) =>
    AttendanceModel(
      id: json['id'] as String?,
      workingHours: json['workingHours'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      date: json['date'] as DateTime?,
      checkIn: json['checkIn'] as DateTime?,
      checkOut: json['checkOut'] as DateTime?,
      attendanceStatus: json['attendanceStatus'] as AttendanceStatus?,
    );

Map<String, dynamic> _$AttendanceModelToJson(
  AttendanceModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('workingHours', instance.workingHours);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('date', instance.date);

  writeNotNull('checkIn', instance.checkIn);

  writeNotNull('checkOut', instance.checkOut);

  writeNotNull('attendanceStatus', instance.attendanceStatus);

  return val;
}
