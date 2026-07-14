// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchEntity _$BatchEntityFromJson(
  Map<String, dynamic> json,
) =>
    BatchEntity(
      productId: json['productId'] as String?,
      batchId: json['batchId'] as String?,
      purchaseQuantity: json['purchaseQuantity'] as double?,
      purchaseCostTotal: json['purchaseCostTotal'] as double?,
      vatAmount: json['vatAmount'] as double?,
      transportCost: json['transportCost'] as double?,
      handlingCost: json['handlingCost'] as double?,
      totalCost: json['totalCost'] as double?,
      purchaseCostPerUnit: json['purchaseCostPerUnit'] as double?,
      baseUnitCost: json['baseUnitCost'] as double?,
      purchaseQuantityInBaseUnit: json['purchaseQuantityInBaseUnit'] as double?,
      remainingQuantityInBaseUnit:
          json['remainingQuantityInBaseUnit'] as double?,
      expiredDate: json['expiredDate'] as DateTime?,
      lastSoldAt: json['lastSoldAt'] as DateTime?,
      purchaseAt: json['purchaseAt'] as DateTime?,
      purchaseUnit: json['purchaseUnit'] == null
          ? null
          : SellingUnitEntity.fromJson(
              json['purchaseUnit'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$BatchEntityToJson(
  BatchEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('batchId', instance.batchId);

  writeNotNull('purchaseQuantity', instance.purchaseQuantity);

  writeNotNull('purchaseCostTotal', instance.purchaseCostTotal);

  writeNotNull('vatAmount', instance.vatAmount);

  writeNotNull('transportCost', instance.transportCost);

  writeNotNull('handlingCost', instance.handlingCost);

  writeNotNull('totalCost', instance.totalCost);

  writeNotNull('purchaseCostPerUnit', instance.purchaseCostPerUnit);

  writeNotNull('baseUnitCost', instance.baseUnitCost);

  writeNotNull(
      'purchaseQuantityInBaseUnit', instance.purchaseQuantityInBaseUnit);

  writeNotNull(
      'remainingQuantityInBaseUnit', instance.remainingQuantityInBaseUnit);

  writeNotNull('expiredDate', instance.expiredDate);

  writeNotNull('lastSoldAt', instance.lastSoldAt);

  writeNotNull('purchaseAt', instance.purchaseAt);

  writeNotNull('purchaseUnit', instance.purchaseUnit);

  return val;
}
