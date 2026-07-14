import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:staff/constants/access_permission_di_keys.dart';
import 'package:staff/applications/managers/access_permission_form_manager.dart';

void registerAccessPermissionFormFieldsGetItDI() {
  // 🎯 AccessPermission Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canSellSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canApproveOrderSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canCreatePurchaseOrderSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canMarkDeliveredSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canUpdateStockSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canEditProductSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canEditPriceSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canCollectCashSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canViewReportSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canApprovePurchaseSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canManageStaffSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.canManageInventorySwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.readOrderSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.writeOrderSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.readProductSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.writeProductSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.readCashSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.writeCashSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.readPurchasesSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessPermissionDIKeys.writePurchasesSwitchCubit,
  );

  // 🛠 Managers
  // 📋 AccessPermission Form Manager
  sl.registerLazySingleton<AccessPermissionFormManager>(
    () => AccessPermissionFormManager(
      canSellSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canSellSwitchCubit),
      canApproveOrderSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canApproveOrderSwitchCubit),
      canCreatePurchaseOrderSwitchCubit: sl<SwitchCubit>(
          instanceName:
              AccessPermissionDIKeys.canCreatePurchaseOrderSwitchCubit),
      canMarkDeliveredSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canMarkDeliveredSwitchCubit),
      canUpdateStockSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canUpdateStockSwitchCubit),
      canEditProductSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canEditProductSwitchCubit),
      canEditPriceSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canEditPriceSwitchCubit),
      canCollectCashSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canCollectCashSwitchCubit),
      canViewReportSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canViewReportSwitchCubit),
      canApprovePurchaseSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canApprovePurchaseSwitchCubit),
      canManageStaffSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canManageStaffSwitchCubit),
      canManageInventorySwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.canManageInventorySwitchCubit),
      readOrderSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.readOrderSwitchCubit),
      writeOrderSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.writeOrderSwitchCubit),
      readProductSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.readProductSwitchCubit),
      writeProductSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.writeProductSwitchCubit),
      readCashSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.readCashSwitchCubit),
      writeCashSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.writeCashSwitchCubit),
      readPurchasesSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.readPurchasesSwitchCubit),
      writePurchasesSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessPermissionDIKeys.writePurchasesSwitchCubit),
    ),
  );
}
