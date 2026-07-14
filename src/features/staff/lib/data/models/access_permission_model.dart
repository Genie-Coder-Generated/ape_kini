import 'package:json_annotation/json_annotation.dart';
import 'package:staff/domain/entities/access_permission_entity.dart';
// import 'package:staff/staff.dart';

/// use this command on your terminal
// dart run build_runner build --delete-conflicting-outputs
// dart run build_runner watch --delete-conflicting-outputs

// Auto generate Staff entity from json and to json
part 'access_permission_model.g.dart';

@JsonSerializable(explicitToJson: true, includeIfNull: false)
class AccessPermissionModel extends AccessPermissionEntity {
  const AccessPermissionModel({
    super.canSell,
    super.canApproveOrder,
    super.canCreatePurchaseOrder,
    super.canMarkDelivered,
    super.canUpdateStock,
    super.canEditProduct,
    super.canEditPrice,
    super.canCollectCash,
    super.canViewReport,
    super.canApprovePurchase,
    super.canManageStaff,
    super.canManageInventory,
    super.readOrder,
    super.writeOrder,
    super.readProduct,
    super.writeProduct,
    super.readCash,
    super.writeCash,
    super.readPurchases,
    super.writePurchases,
  });

  factory AccessPermissionModel.fromJson(Map<String, dynamic> json) =>
      _$AccessPermissionModelFromJson(json);

  @override
  Map<String, dynamic> toJson() => _$AccessPermissionModelToJson(this);
}
