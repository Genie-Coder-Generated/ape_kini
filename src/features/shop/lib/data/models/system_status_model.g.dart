// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_status_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SystemStatusModel _$SystemStatusModelFromJson(Map<String, dynamic> json) =>
    SystemStatusModel(
      lockedAt: json['lockedAt'] as DateTime?,
      shopStatus: json['shopStatus'] as ShopStatus?,
      lockReason: json['lockReason'] as LockReason?,
    );

Map<String, dynamic> _$SystemStatusModelToJson(
  SystemStatusModel instance,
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
