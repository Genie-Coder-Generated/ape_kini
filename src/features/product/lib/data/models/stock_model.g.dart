// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

StockModel _$StockModelFromJson(Map<String, dynamic> json) => StockModel(
      stockId: json['stockId'] as String?,
      quantity: json['quantity'] as double?,
      minStockAlert: json['minStockAlert'] as double?,
      baseUnitQuantity: json['baseUnitQuantity'] as double?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      unit: json['unit'] == null
          ? null
          : UnitEntity.fromJson(
              json['unit'] as Map<String, dynamic>,
            ),
      inStock: json['inStock'] as bool?,
    );

Map<String, dynamic> _$StockModelToJson(
  StockModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('stockId', instance.stockId);

  writeNotNull('quantity', instance.quantity);

  writeNotNull('minStockAlert', instance.minStockAlert);

  writeNotNull('baseUnitQuantity', instance.baseUnitQuantity);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('unit', instance.unit);

  writeNotNull('inStock', instance.inStock);

  return val;
}
