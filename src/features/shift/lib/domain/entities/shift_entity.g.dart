// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShiftEntity _$ShiftEntityFromJson(
  Map<String, dynamic> json,
) =>
    ShiftEntity(
      id: json['id'] as String?,
      zone: json['zone'] as String?,
      totalDeliveries: json['totalDeliveries'] as int?,
      totalEarnings: json['totalEarnings'] as double?,
      totalHours: json['totalHours'] as double?,
      shiftDate: json['shiftDate'] as DateTime?,
      startTime: json['startTime'] as DateTime?,
      endTime: json['endTime'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      status: json['status'] as ShiftStatus?,
    );

Map<String, dynamic> _$ShiftEntityToJson(
  ShiftEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('id', instance.id);

  writeNotNull('zone', instance.zone);

  writeNotNull('totalDeliveries', instance.totalDeliveries);

  writeNotNull('totalEarnings', instance.totalEarnings);

  writeNotNull('totalHours', instance.totalHours);

  writeNotNull('shiftDate', instance.shiftDate);

  writeNotNull('startTime', instance.startTime);

  writeNotNull('endTime', instance.endTime);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('status', instance.status);

  return val;
}
