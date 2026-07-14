// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'supplier_return_model.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

SupplierReturnModel _$SupplierReturnModelFromJson(Map<String, dynamic> json) =>
    SupplierReturnModel(
      returnId: json['returnId'] as String?,
      shopId: json['shopId'] as String?,
      supplierId: json['supplierId'] as String?,
      productId: json['productId'] as String?,
      batchId: json['batchId'] as String?,
      returnedQuantityInBaseUnit: json['returnedQuantityInBaseUnit'] as double?,
      refundAmountExpected: json['refundAmountExpected'] as double?,
      returnedAt: json['returnedAt'] as DateTime?,
      reason: json['reason'] as String?,
      acceptedBySupplier: json['acceptedBySupplier'] as bool?,
    );

Map<String, dynamic> _$SupplierReturnModelToJson(
  SupplierReturnModel instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('returnId', instance.returnId);

  writeNotNull('shopId', instance.shopId);

  writeNotNull('supplierId', instance.supplierId);

  writeNotNull('productId', instance.productId);

  writeNotNull('batchId', instance.batchId);

  writeNotNull(
      'returnedQuantityInBaseUnit', instance.returnedQuantityInBaseUnit);

  writeNotNull('refundAmountExpected', instance.refundAmountExpected);

  writeNotNull('returnedAt', instance.returnedAt);

  writeNotNull('reason', instance.reason);

  writeNotNull('acceptedBySupplier', instance.acceptedBySupplier);

  return val;
}
