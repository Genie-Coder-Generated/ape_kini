// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

CashEntity _$CashEntityFromJson(
  Map<String, dynamic> json,
) =>
    CashEntity(
      shopId: json['shopId'] as String?,
      id: json['id'] as String?,
      notes: json['notes'] as String?,
      closingBalance: json['closingBalance'] as double?,
      date: json['date'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
    );

Map<String, dynamic> _$CashEntityToJson(
  CashEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('shopId', instance.shopId);

  writeNotNull('id', instance.id);

  writeNotNull('notes', instance.notes);

  writeNotNull('closingBalance', instance.closingBalance);

  writeNotNull('date', instance.date);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  return val;
}
