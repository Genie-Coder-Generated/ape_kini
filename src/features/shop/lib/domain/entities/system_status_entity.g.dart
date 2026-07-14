// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_status_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemStatusEntity _$SystemStatusEntityFromJson(
  Map<String, dynamic> json,
) =>
    SystemStatusEntity(
      lockedAt: json['lockedAt'] as DateTime?,
      shopStatus: json['shopStatus'] as ShopStatus?,
      lockReason: json['lockReason'] as LockReason?,
    );

Map<String, dynamic> _$SystemStatusEntityToJson(
  SystemStatusEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('lockedAt', instance.lockedAt);

  writeNotNull('shopStatus', instance.shopStatus);

  writeNotNull('lockReason', instance.lockReason);

  return val;
}
