// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'access_permission_entity.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

AccessPermissionEntity _$AccessPermissionEntityFromJson(
  Map<String, dynamic> json,
) =>
    AccessPermissionEntity(
      canSell: json['canSell'] as bool?,
      canApproveOrder: json['canApproveOrder'] as bool?,
      canCreatePurchaseOrder: json['canCreatePurchaseOrder'] as bool?,
      canMarkDelivered: json['canMarkDelivered'] as bool?,
      canUpdateStock: json['canUpdateStock'] as bool?,
      canEditProduct: json['canEditProduct'] as bool?,
      canEditPrice: json['canEditPrice'] as bool?,
      canCollectCash: json['canCollectCash'] as bool?,
      canViewReport: json['canViewReport'] as bool?,
      canApprovePurchase: json['canApprovePurchase'] as bool?,
      canManageStaff: json['canManageStaff'] as bool?,
      canManageInventory: json['canManageInventory'] as bool?,
      readOrder: json['readOrder'] as bool?,
      writeOrder: json['writeOrder'] as bool?,
      readProduct: json['readProduct'] as bool?,
      writeProduct: json['writeProduct'] as bool?,
      readCash: json['readCash'] as bool?,
      writeCash: json['writeCash'] as bool?,
      readPurchases: json['readPurchases'] as bool?,
      writePurchases: json['writePurchases'] as bool?,
    );

Map<String, dynamic> _$AccessPermissionEntityToJson(
  AccessPermissionEntity instance,
) {
  final val = <String, dynamic>{};

  void writeNotNull(String key, dynamic value) {
    if (value != null) {
      val[key] = value;
    }
  }

  writeNotNull('canSell', instance.canSell);

  writeNotNull('canApproveOrder', instance.canApproveOrder);

  writeNotNull('canCreatePurchaseOrder', instance.canCreatePurchaseOrder);

  writeNotNull('canMarkDelivered', instance.canMarkDelivered);

  writeNotNull('canUpdateStock', instance.canUpdateStock);

  writeNotNull('canEditProduct', instance.canEditProduct);

  writeNotNull('canEditPrice', instance.canEditPrice);

  writeNotNull('canCollectCash', instance.canCollectCash);

  writeNotNull('canViewReport', instance.canViewReport);

  writeNotNull('canApprovePurchase', instance.canApprovePurchase);

  writeNotNull('canManageStaff', instance.canManageStaff);

  writeNotNull('canManageInventory', instance.canManageInventory);

  writeNotNull('readOrder', instance.readOrder);

  writeNotNull('writeOrder', instance.writeOrder);

  writeNotNull('readProduct', instance.readProduct);

  writeNotNull('writeProduct', instance.writeProduct);

  writeNotNull('readCash', instance.readCash);

  writeNotNull('writeCash', instance.writeCash);

  writeNotNull('readPurchases', instance.readPurchases);

  writeNotNull('writePurchases', instance.writePurchases);

  return val;
}
