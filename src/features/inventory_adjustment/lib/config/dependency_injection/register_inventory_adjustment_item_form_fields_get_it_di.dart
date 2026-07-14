import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_item_di_keys.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_item_form_manager.dart';

void registerInventoryAdjustmentItemFormFieldsGetItDI() {
  // 🎯 InventoryAdjustmentItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentItemDIKeys.productNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentItemDIKeys.previousQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentItemDIKeys.adjustedQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentItemDIKeys.newQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentItemDIKeys.unitCostFieldCubit,
  );

  // 🛠 Managers
  // 📋 InventoryAdjustmentItem Form Manager
  sl.registerLazySingleton<InventoryAdjustmentItemFormManager>(
    () => InventoryAdjustmentItemFormManager(
      productNameFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentItemDIKeys.productNameFieldCubit),
      previousQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName:
              InventoryAdjustmentItemDIKeys.previousQuantityFieldCubit),
      adjustedQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName:
              InventoryAdjustmentItemDIKeys.adjustedQuantityFieldCubit),
      newQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentItemDIKeys.newQuantityFieldCubit),
      unitCostFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentItemDIKeys.unitCostFieldCubit),
    ),
  );
}
