// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'earning_breakdown_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

EarningBreakdownEntity _$EarningBreakdownEntityFromJson(
  Map<String, dynamic> json,
) =>
    EarningBreakdownEntity(
      baseAmount: json['baseAmount'] as double?,
      bonusAmount: json['bonusAmount'] as double?,
      tipAmount: json['tipAmount'] as double?,
      penaltyAmount: json['penaltyAmount'] as double?,
      netAmount: json['netAmount'] as double?,
    );

Map<String, dynamic> _$EarningBreakdownEntityToJson(
  EarningBreakdownEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('baseAmount', instance.baseAmount);

  writeNotNull('bonusAmount', instance.bonusAmount);

  writeNotNull('tipAmount', instance.tipAmount);

  writeNotNull('penaltyAmount', instance.penaltyAmount);

  writeNotNull('netAmount', instance.netAmount);

  return val;
}
