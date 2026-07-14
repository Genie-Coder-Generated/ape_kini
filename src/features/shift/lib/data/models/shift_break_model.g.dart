// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shift_break_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShiftBreakModel _$ShiftBreakModelFromJson(Map<String, dynamic> json) =>
    ShiftBreakModel(
      reason: json['reason'] as String?,
      duration: json['duration'] as int?,
      breakStart: json['breakStart'] as DateTime?,
      breakEnd: json['breakEnd'] as DateTime?,
    );

Map<String, dynamic> _$ShiftBreakModelToJson(
  ShiftBreakModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('reason', instance.reason);

  writeNotNull('duration', instance.duration);

  writeNotNull('breakStart', instance.breakStart);

  writeNotNull('breakEnd', instance.breakEnd);

  return val;
}
