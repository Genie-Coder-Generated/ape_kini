// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sell_capabilities_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SellCapabilitiesModel _$SellCapabilitiesModelFromJson(
        Map<String, dynamic> json) =>
    SellCapabilitiesModel(
      canSellRetail: json['canSellRetail'] as bool?,
      canSellWholesale: json['canSellWholesale'] as bool?,
      canSupply: json['canSupply'] as bool?,
    );

Map<String, dynamic> _$SellCapabilitiesModelToJson(
  SellCapabilitiesModel instance,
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
