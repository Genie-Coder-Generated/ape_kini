import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:inventory/constants/inventory_di_keys.dart';
import 'package:inventory/applications/managers/inventory_form_manager.dart';

void registerInventoryFormFieldsGetItDI() {
  // 🎯 Inventory Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryDIKeys.binLocationFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: InventoryDIKeys.currentStockFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryDIKeys.reservedStockFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryDIKeys.availableStockFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: InventoryDIKeys.minStockLevelFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryDIKeys.reorderQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryDIKeys.branchPriceFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: InventoryDIKeys.isLowStockSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: InventoryDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: InventoryDIKeys.lastSoldAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: InventoryDIKeys.lastRestockedAtFieldCubit,
  );

  // 🛠 Managers
  // 📋 Inventory Form Manager
  sl.registerLazySingleton<InventoryFormManager>(
    () => InventoryFormManager(
      binLocationFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.binLocationFieldCubit),
      currentStockFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.currentStockFieldCubit),
      reservedStockFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.reservedStockFieldCubit),
      availableStockFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.availableStockFieldCubit),
      minStockLevelFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.minStockLevelFieldCubit),
      reorderQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.reorderQuantityFieldCubit),
      branchPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryDIKeys.branchPriceFieldCubit),
      isLowStockSwitchCubit:
          sl<SwitchCubit>(instanceName: InventoryDIKeys.isLowStockSwitchCubit),
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: InventoryDIKeys.isActiveSwitchCubit),
      lastSoldAtFieldCubit:
          sl<DateTimeCubit>(instanceName: InventoryDIKeys.lastSoldAtFieldCubit),
      lastRestockedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: InventoryDIKeys.lastRestockedAtFieldCubit),
    ),
  );
}
