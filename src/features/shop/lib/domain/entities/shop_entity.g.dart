// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'shop_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

ShopEntity _$ShopEntityFromJson(
  Map<String, dynamic> json,
) =>
    ShopEntity(
      ownerId: json['ownerId'] as String?,
      id: json['id'] as String?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      contact: json['contact'] == null
          ? null
          : ContactEntity.fromJson(
              json['contact'] as Map<String, dynamic>,
            ),
      address: json['address'] == null
          ? null
          : AddressEntity.fromJson(
              json['address'] as Map<String, dynamic>,
            ),
      publicProfile: json['publicProfile'] == null
          ? null
          : PublicShopEntity.fromJson(
              json['publicProfile'] as Map<String, dynamic>,
            ),
      businessSettings: json['businessSettings'] == null
          ? null
          : BusinessSettingsEntity.fromJson(
              json['businessSettings'] as Map<String, dynamic>,
            ),
      systemStatus: json['systemStatus'] == null
          ? null
          : SystemStatusEntity.fromJson(
              json['systemStatus'] as Map<String, dynamic>,
            ),
      currentSubscription: json['currentSubscription'] == null
          ? null
          : CurrentSubscriptionEntity.fromJson(
              json['currentSubscription'] as Map<String, dynamic>,
            ),
      accessControl: json['accessControl'] == null
          ? null
          : AccessControlEntity.fromJson(
              json['accessControl'] as Map<String, dynamic>,
            ),
      shopMetrics: json['shopMetrics'] == null
          ? null
          : ShopMetricsEntity.fromJson(
              json['shopMetrics'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$ShopEntityToJson(
  ShopEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('ownerId', instance.ownerId);

  writeNotNull('id', instance.id);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('contact', instance.contact);

  writeNotNull('address', instance.address);

  writeNotNull('publicProfile', instance.publicProfile);

  writeNotNull('businessSettings', instance.businessSettings);

  writeNotNull('systemStatus', instance.systemStatus);

  writeNotNull('currentSubscription', instance.currentSubscription);

  writeNotNull('accessControl', instance.accessControl);

  writeNotNull('shopMetrics', instance.shopMetrics);

  return val;
}
