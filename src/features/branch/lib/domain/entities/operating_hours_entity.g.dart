// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'operating_hours_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

OperatingHoursEntity _$OperatingHoursEntityFromJson(
  Map<String, dynamic> json,
) =>
    OperatingHoursEntity(
      day: json['day'] as String?,
      openTime: json['openTime'] as String?,
      closeTime: json['closeTime'] as String?,
      isClosed: json['isClosed'] as bool?,
    );

Map<String, dynamic> _$OperatingHoursEntityToJson(
  OperatingHoursEntity instance,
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
