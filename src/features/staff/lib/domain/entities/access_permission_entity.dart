import 'package:image_uploader/image_uploader.dart';
import 'package:equatable/equatable.dart';
import 'package:json_annotation/json_annotation.dart';
// import 'package:staff/staff.dart';

// Auto generate Staff entity from json and to json
part 'access_permission_entity.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AccessPermissionEntity extends Equatable {
  // todo! create your required fields

  @JsonKey(defaultValue: true)
  final bool? canSell;

  @JsonKey(defaultValue: true)
  final bool? canApproveOrder;

  @JsonKey(defaultValue: true)
  final bool? canCreatePurchaseOrder;

  @JsonKey(defaultValue: true)
  final bool? canMarkDelivered;

  @JsonKey(defaultValue: true)
  final bool? canUpdateStock;

  @JsonKey(defaultValue: true)
  final bool? canEditProduct;

  @JsonKey(defaultValue: true)
  final bool? canEditPrice;

  @JsonKey(defaultValue: true)
  final bool? canCollectCash;

  @JsonKey(defaultValue: true)
  final bool? canViewReport;

  @JsonKey(defaultValue: true)
  final bool? canApprovePurchase;

  @JsonKey(defaultValue: true)
  final bool? canManageStaff;

  @JsonKey(defaultValue: true)
  final bool? canManageInventory;

  @JsonKey(defaultValue: true)
  final bool? readOrder;

  @JsonKey(defaultValue: true)
  final bool? writeOrder;

  @JsonKey(defaultValue: true)
  final bool? readProduct;

  @JsonKey(defaultValue: true)
  final bool? writeProduct;

  @JsonKey(defaultValue: true)
  final bool? readCash;

  @JsonKey(defaultValue: true)
  final bool? writeCash;

  @JsonKey(defaultValue: true)
  final bool? readPurchases;

  @JsonKey(defaultValue: true)
  final bool? writePurchases;

  const AccessPermissionEntity({
    this.canSell,
    this.canApproveOrder,
    this.canCreatePurchaseOrder,
    this.canMarkDelivered,
    this.canUpdateStock,
    this.canEditProduct,
    this.canEditPrice,
    this.canCollectCash,
    this.canViewReport,
    this.canApprovePurchase,
    this.canManageStaff,
    this.canManageInventory,
    this.readOrder,
    this.writeOrder,
    this.readProduct,
    this.writeProduct,
    this.readCash,
    this.writeCash,
    this.readPurchases,
    this.writePurchases,
  });

  AccessPermissionEntity copyWith({
    bool? canSell,
    bool? canApproveOrder,
    bool? canCreatePurchaseOrder,
    bool? canMarkDelivered,
    bool? canUpdateStock,
    bool? canEditProduct,
    bool? canEditPrice,
    bool? canCollectCash,
    bool? canViewReport,
    bool? canApprovePurchase,
    bool? canManageStaff,
    bool? canManageInventory,
    bool? readOrder,
    bool? writeOrder,
    bool? readProduct,
    bool? writeProduct,
    bool? readCash,
    bool? writeCash,
    bool? readPurchases,
    bool? writePurchases,
  }) {
    return AccessPermissionEntity(
      canSell: canSell ?? this.canSell,
      canApproveOrder: canApproveOrder ?? this.canApproveOrder,
      canCreatePurchaseOrder:
          canCreatePurchaseOrder ?? this.canCreatePurchaseOrder,
      canMarkDelivered: canMarkDelivered ?? this.canMarkDelivered,
      canUpdateStock: canUpdateStock ?? this.canUpdateStock,
      canEditProduct: canEditProduct ?? this.canEditProduct,
      canEditPrice: canEditPrice ?? this.canEditPrice,
      canCollectCash: canCollectCash ?? this.canCollectCash,
      canViewReport: canViewReport ?? this.canViewReport,
      canApprovePurchase: canApprovePurchase ?? this.canApprovePurchase,
      canManageStaff: canManageStaff ?? this.canManageStaff,
      canManageInventory: canManageInventory ?? this.canManageInventory,
      readOrder: readOrder ?? this.readOrder,
      writeOrder: writeOrder ?? this.writeOrder,
      readProduct: readProduct ?? this.readProduct,
      writeProduct: writeProduct ?? this.writeProduct,
      readCash: readCash ?? this.readCash,
      writeCash: writeCash ?? this.writeCash,
      readPurchases: readPurchases ?? this.readPurchases,
      writePurchases: writePurchases ?? this.writePurchases,
    );
  }

  factory AccessPermissionEntity.fromJson(Map<String, dynamic> json) =>
      _$AccessPermissionEntityFromJson(json);

  Map<String, dynamic> toJson() => _$AccessPermissionEntityToJson(this);

  @override
  List<Object?> get props => [
        canSell,
        canApproveOrder,
        canCreatePurchaseOrder,
        canMarkDelivered,
        canUpdateStock,
        canEditProduct,
        canEditPrice,
        canCollectCash,
        canViewReport,
        canApprovePurchase,
        canManageStaff,
        canManageInventory,
        readOrder,
        writeOrder,
        readProduct,
        writeProduct,
        readCash,
        writeCash,
        readPurchases,
        writePurchases,
      ];
}
