// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sell_capabilities_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellCapabilitiesEntity _$SellCapabilitiesEntityFromJson(
  Map<String, dynamic> json,
) =>
    SellCapabilitiesEntity(
      canSellRetail: json['canSellRetail'] as bool?,
      canSellWholesale: json['canSellWholesale'] as bool?,
      canSupply: json['canSupply'] as bool?,
    );

Map<String, dynamic> _$SellCapabilitiesEntityToJson(
  SellCapabilitiesEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('canSellRetail', instance.canSellRetail);

  writeNotNull('canSellWholesale', instance.canSellWholesale);

  writeNotNull('canSupply', instance.canSupply);

  return val;
}
