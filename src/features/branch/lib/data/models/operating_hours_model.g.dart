// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operating_hours_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperatingHoursModel _$OperatingHoursModelFromJson(Map<String, dynamic> json) =>
    OperatingHoursModel(
      day: json['day'] as String?,
      openTime: json['openTime'] as String?,
      closeTime: json['closeTime'] as String?,
      isClosed: json['isClosed'] as bool?,
    );

Map<String, dynamic> _$OperatingHoursModelToJson(
  OperatingHoursModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('day', instance.day);

  writeNotNull('openTime', instance.openTime);

  writeNotNull('closeTime', instance.closeTime);

  writeNotNull('isClosed', instance.isClosed);

  return val;
}
