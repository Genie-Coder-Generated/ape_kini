import 'package:staff/data/models/access_permission_model.dart';
import 'package:staff/domain/entities/access_permission_entity.dart';

extension AccessPermissionModelToEntity on AccessPermissionModel {
  AccessPermissionEntity toEntity() {
    return AccessPermissionEntity(
        canSell: canSell,
        canApproveOrder: canApproveOrder,
        canCreatePurchaseOrder: canCreatePurchaseOrder,
        canMarkDelivered: canMarkDelivered,
        canUpdateStock: canUpdateStock,
        canEditProduct: canEditProduct,
        canEditPrice: canEditPrice,
        canCollectCash: canCollectCash,
        canViewReport: canViewReport,
        canApprovePurchase: canApprovePurchase,
        canManageStaff: canManageStaff,
        canManageInventory: canManageInventory,
        readOrder: readOrder,
        writeOrder: writeOrder,
        readProduct: readProduct,
        writeProduct: writeProduct,
        readCash: readCash,
        writeCash: writeCash,
        readPurchases: readPurchases,
        writePurchases: writePurchases);
  }
}

extension AccessPermissionEntityToModel on AccessPermissionEntity {
  AccessPermissionModel toModel() {
    return AccessPermissionModel(
        canSell: canSell,
        canApproveOrder: canApproveOrder,
        canCreatePurchaseOrder: canCreatePurchaseOrder,
        canMarkDelivered: canMarkDelivered,
        canUpdateStock: canUpdateStock,
        canEditProduct: canEditProduct,
        canEditPrice: canEditPrice,
        canCollectCash: canCollectCash,
        canViewReport: canViewReport,
        canApprovePurchase: canApprovePurchase,
        canManageStaff: canManageStaff,
        canManageInventory: canManageInventory,
        readOrder: readOrder,
        writeOrder: writeOrder,
        readProduct: readProduct,
        writeProduct: writeProduct,
        readCash: readCash,
        writeCash: writeCash,
        readPurchases: readPurchases,
        writePurchases: writePurchases);
  }
}
