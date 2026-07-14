// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plan_features_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

PlanFeaturesEntity _$PlanFeaturesEntityFromJson(
  Map<String, dynamic> json,
) =>
    PlanFeaturesEntity(
      maxProducts: json['maxProducts'] as int?,
      maxStaff: json['maxStaff'] as int?,
      maxOrders: json['maxOrders'] as int?,
      storageGB: json['storageGB'] as int?,
      analyticsEnabled: json['analyticsEnabled'] as bool?,
      prioritySupport: json['prioritySupport'] as bool?,
      customDomain: json['customDomain'] as bool?,
    );

Map<String, dynamic> _$PlanFeaturesEntityToJson(
  PlanFeaturesEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('maxProducts', instance.maxProducts);

  writeNotNull('maxStaff', instance.maxStaff);

  writeNotNull('maxOrders', instance.maxOrders);

  writeNotNull('storageGB', instance.storageGB);

  writeNotNull('analyticsEnabled', instance.analyticsEnabled);

  writeNotNull('prioritySupport', instance.prioritySupport);

  writeNotNull('customDomain', instance.customDomain);

  return val;
}
