// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_loss_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

BatchLossEntity _$BatchLossEntityFromJson(
  Map<String, dynamic> json,
) =>
    BatchLossEntity(
      productId: json['productId'] as String?,
      variantId: json['variantId'] as String?,
      batchId: json['batchId'] as String?,
      supplierId: json['supplierId'] as String?,
      id: json['id'] as String?,
      supplierImgUrl: json['supplierImgUrl'] as String?,
      supplierPhone: json['supplierPhone'] as String?,
      quantityInBaseUnit: json['quantityInBaseUnit'] as double?,
      purchaseCost: json['purchaseCost'] as double?,
      refundAmount: json['refundAmount'] as double?,
      lossAmount: json['lossAmount'] as double?,
      isReturnable: json['isReturnable'] as bool?,
      expiredAt: json['expiredAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      batchLossReason: json['batchLossReason'] as BatchLossReason?,
      batchLossStatus: json['batchLossStatus'] as BatchLossStatus?,
      note: json['note'] as String?,
      supplierName: json['supplierName'] as String?,
    );

Map<String, dynamic> _$BatchLossEntityToJson(
  BatchLossEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('variantId', instance.variantId);

  writeNotNull('batchId', instance.batchId);

  writeNotNull('supplierId', instance.supplierId);

  writeNotNull('id', instance.id);

  writeNotNull('supplierImgUrl', instance.supplierImgUrl);

  writeNotNull('supplierPhone', instance.supplierPhone);

  writeNotNull('quantityInBaseUnit', instance.quantityInBaseUnit);

  writeNotNull('purchaseCost', instance.purchaseCost);

  writeNotNull('refundAmount', instance.refundAmount);

  writeNotNull('lossAmount', instance.lossAmount);

  writeNotNull('isReturnable', instance.isReturnable);

  writeNotNull('expiredAt', instance.expiredAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('batchLossReason', instance.batchLossReason);

  writeNotNull('batchLossStatus', instance.batchLossStatus);

  writeNotNull('note', instance.note);

  writeNotNull('supplierName', instance.supplierName);

  return val;
}
