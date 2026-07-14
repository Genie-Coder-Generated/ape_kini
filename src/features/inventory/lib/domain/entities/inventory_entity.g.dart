// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'inventory_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

InventoryEntity _$InventoryEntityFromJson(
  Map<String, dynamic> json,
) =>
    InventoryEntity(
      productId: json['productId'] as String?,
      batchId: json['batchId'] as String?,
      binLocation: json['binLocation'] as String?,
      currentStock: json['currentStock'] as double?,
      reservedStock: json['reservedStock'] as double?,
      availableStock: json['availableStock'] as double?,
      minStockLevel: json['minStockLevel'] as double?,
      reorderQuantity: json['reorderQuantity'] as double?,
      branchPrice: json['branchPrice'] as double?,
      isLowStock: json['isLowStock'] as bool?,
      isActive: json['isActive'] as bool?,
      lastSoldAt: json['lastSoldAt'] as DateTime?,
      lastRestockedAt: json['lastRestockedAt'] as DateTime?,
      createdAt: json['createdAt'] as DateTime?,
      updatedAt: json['updatedAt'] as DateTime?,
      product: json['product'] == null
          ? null
          : ProductSnapshotEntity.fromJson(
              json['product'] as Map<String, dynamic>,
            ),
      batch: json['batch'] == null
          ? null
          : BatchEntity.fromJson(
              json['batch'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$InventoryEntityToJson(
  InventoryEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('productId', instance.productId);

  writeNotNull('batchId', instance.batchId);

  writeNotNull('binLocation', instance.binLocation);

  writeNotNull('currentStock', instance.currentStock);

  writeNotNull('reservedStock', instance.reservedStock);

  writeNotNull('availableStock', instance.availableStock);

  writeNotNull('minStockLevel', instance.minStockLevel);

  writeNotNull('reorderQuantity', instance.reorderQuantity);

  writeNotNull('branchPrice', instance.branchPrice);

  writeNotNull('isLowStock', instance.isLowStock);

  writeNotNull('isActive', instance.isActive);

  writeNotNull('lastSoldAt', instance.lastSoldAt);

  writeNotNull('lastRestockedAt', instance.lastRestockedAt);

  writeNotNull('createdAt', instance.createdAt);

  writeNotNull('updatedAt', instance.updatedAt);

  writeNotNull('product', instance.product);

  writeNotNull('batch', instance.batch);

  return val;
}
