import 'package:staff/domain/entities/access_permission_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

class AccessPermissionFormManager {
  AccessPermissionFormManager({
    required this.canSellSwitchCubit,
    required this.canApproveOrderSwitchCubit,
    required this.canCreatePurchaseOrderSwitchCubit,
    required this.canMarkDeliveredSwitchCubit,
    required this.canUpdateStockSwitchCubit,
    required this.canEditProductSwitchCubit,
    required this.canEditPriceSwitchCubit,
    required this.canCollectCashSwitchCubit,
    required this.canViewReportSwitchCubit,
    required this.canApprovePurchaseSwitchCubit,
    required this.canManageStaffSwitchCubit,
    required this.canManageInventorySwitchCubit,
    required this.readOrderSwitchCubit,
    required this.writeOrderSwitchCubit,
    required this.readProductSwitchCubit,
    required this.writeProductSwitchCubit,
    required this.readCashSwitchCubit,
    required this.writeCashSwitchCubit,
    required this.readPurchasesSwitchCubit,
    required this.writePurchasesSwitchCubit,
  });

  // ------- Declare Fields -------

  final SwitchCubit canSellSwitchCubit;

  final SwitchCubit canApproveOrderSwitchCubit;

  final SwitchCubit canCreatePurchaseOrderSwitchCubit;

  final SwitchCubit canMarkDeliveredSwitchCubit;

  final SwitchCubit canUpdateStockSwitchCubit;

  final SwitchCubit canEditProductSwitchCubit;

  final SwitchCubit canEditPriceSwitchCubit;

  final SwitchCubit canCollectCashSwitchCubit;

  final SwitchCubit canViewReportSwitchCubit;

  final SwitchCubit canApprovePurchaseSwitchCubit;

  final SwitchCubit canManageStaffSwitchCubit;

  final SwitchCubit canManageInventorySwitchCubit;

  final SwitchCubit readOrderSwitchCubit;

  final SwitchCubit writeOrderSwitchCubit;

  final SwitchCubit readProductSwitchCubit;

  final SwitchCubit writeProductSwitchCubit;

  final SwitchCubit readCashSwitchCubit;

  final SwitchCubit writeCashSwitchCubit;

  final SwitchCubit readPurchasesSwitchCubit;

  final SwitchCubit writePurchasesSwitchCubit;

  // ------- Getters -------

  SwitchCubit get canSellCubit => canSellSwitchCubit;

  SwitchCubit get canApproveOrderCubit => canApproveOrderSwitchCubit;

  SwitchCubit get canCreatePurchaseOrderCubit =>
      canCreatePurchaseOrderSwitchCubit;

  SwitchCubit get canMarkDeliveredCubit => canMarkDeliveredSwitchCubit;

  SwitchCubit get canUpdateStockCubit => canUpdateStockSwitchCubit;

  SwitchCubit get canEditProductCubit => canEditProductSwitchCubit;

  SwitchCubit get canEditPriceCubit => canEditPriceSwitchCubit;

  SwitchCubit get canCollectCashCubit => canCollectCashSwitchCubit;

  SwitchCubit get canViewReportCubit => canViewReportSwitchCubit;

  SwitchCubit get canApprovePurchaseCubit => canApprovePurchaseSwitchCubit;

  SwitchCubit get canManageStaffCubit => canManageStaffSwitchCubit;

  SwitchCubit get canManageInventoryCubit => canManageInventorySwitchCubit;

  SwitchCubit get readOrderCubit => readOrderSwitchCubit;

  SwitchCubit get writeOrderCubit => writeOrderSwitchCubit;

  SwitchCubit get readProductCubit => readProductSwitchCubit;

  SwitchCubit get writeProductCubit => writeProductSwitchCubit;

  SwitchCubit get readCashCubit => readCashSwitchCubit;

  SwitchCubit get writeCashCubit => writeCashSwitchCubit;

  SwitchCubit get readPurchasesCubit => readPurchasesSwitchCubit;

  SwitchCubit get writePurchasesCubit => writePurchasesSwitchCubit;

  // ------- Value getters -------

  bool? get canSell => canSellSwitchCubit.state.value;

  bool? get canApproveOrder => canApproveOrderSwitchCubit.state.value;

  bool? get canCreatePurchaseOrder =>
      canCreatePurchaseOrderSwitchCubit.state.value;

  bool? get canMarkDelivered => canMarkDeliveredSwitchCubit.state.value;

  bool? get canUpdateStock => canUpdateStockSwitchCubit.state.value;

  bool? get canEditProduct => canEditProductSwitchCubit.state.value;

  bool? get canEditPrice => canEditPriceSwitchCubit.state.value;

  bool? get canCollectCash => canCollectCashSwitchCubit.state.value;

  bool? get canViewReport => canViewReportSwitchCubit.state.value;

  bool? get canApprovePurchase => canApprovePurchaseSwitchCubit.state.value;

  bool? get canManageStaff => canManageStaffSwitchCubit.state.value;

  bool? get canManageInventory => canManageInventorySwitchCubit.state.value;

  bool? get readOrder => readOrderSwitchCubit.state.value;

  bool? get writeOrder => writeOrderSwitchCubit.state.value;

  bool? get readProduct => readProductSwitchCubit.state.value;

  bool? get writeProduct => writeProductSwitchCubit.state.value;

  bool? get readCash => readCashSwitchCubit.state.value;

  bool? get writeCash => writeCashSwitchCubit.state.value;

  bool? get readPurchases => readPurchasesSwitchCubit.state.value;

  bool? get writePurchases => writePurchasesSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    canSellSwitchCubit.clear();

    canApproveOrderSwitchCubit.clear();

    canCreatePurchaseOrderSwitchCubit.clear();

    canMarkDeliveredSwitchCubit.clear();

    canUpdateStockSwitchCubit.clear();

    canEditProductSwitchCubit.clear();

    canEditPriceSwitchCubit.clear();

    canCollectCashSwitchCubit.clear();

    canViewReportSwitchCubit.clear();

    canApprovePurchaseSwitchCubit.clear();

    canManageStaffSwitchCubit.clear();

    canManageInventorySwitchCubit.clear();

    readOrderSwitchCubit.clear();

    writeOrderSwitchCubit.clear();

    readProductSwitchCubit.clear();

    writeProductSwitchCubit.clear();

    readCashSwitchCubit.clear();

    writeCashSwitchCubit.clear();

    readPurchasesSwitchCubit.clear();

    writePurchasesSwitchCubit.clear();

    debugPrint('AccessPermissionFormManager | clear |'
        '\n canSell: ${canSellSwitchCubit.state.value}'
        '\n canApproveOrder: ${canApproveOrderSwitchCubit.state.value}'
        '\n canCreatePurchaseOrder: ${canCreatePurchaseOrderSwitchCubit.state.value}'
        '\n canMarkDelivered: ${canMarkDeliveredSwitchCubit.state.value}'
        '\n canUpdateStock: ${canUpdateStockSwitchCubit.state.value}'
        '\n canEditProduct: ${canEditProductSwitchCubit.state.value}'
        '\n canEditPrice: ${canEditPriceSwitchCubit.state.value}'
        '\n canCollectCash: ${canCollectCashSwitchCubit.state.value}'
        '\n canViewReport: ${canViewReportSwitchCubit.state.value}'
        '\n canApprovePurchase: ${canApprovePurchaseSwitchCubit.state.value}'
        '\n canManageStaff: ${canManageStaffSwitchCubit.state.value}'
        '\n canManageInventory: ${canManageInventorySwitchCubit.state.value}'
        '\n readOrder: ${readOrderSwitchCubit.state.value}'
        '\n writeOrder: ${writeOrderSwitchCubit.state.value}'
        '\n readProduct: ${readProductSwitchCubit.state.value}'
        '\n writeProduct: ${writeProductSwitchCubit.state.value}'
        '\n readCash: ${readCashSwitchCubit.state.value}'
        '\n writeCash: ${writeCashSwitchCubit.state.value}'
        '\n readPurchases: ${readPurchasesSwitchCubit.state.value}'
        '\n writePurchases: ${writePurchasesSwitchCubit.state.value}');
  }

  /// ------- Get AccessPermissionEntity from form -------
  AccessPermissionEntity? getAccessPermissionEntity({
    String? staffId,
  }) {
    // Validation is only required if creating a new staff
    final bool isCreating = staffId == null;

    if (!validate(isCreating: isCreating)) return null;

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
      writePurchases: writePurchases,
    );
  }
}
