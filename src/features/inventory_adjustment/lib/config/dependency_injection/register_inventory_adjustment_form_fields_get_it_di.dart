import 'package:inventory_adjustment/data/enums/adjustment_type.dart';

import 'package:inventory_adjustment/data/enums/adjustment_reason.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:inventory_adjustment/constants/inventory_adjustment_di_keys.dart';
import 'package:inventory_adjustment/applications/managers/inventory_adjustment_form_manager.dart';

void registerInventoryAdjustmentFormFieldsGetItDI() {
  // 🎯 InventoryAdjustment Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.variantNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.batchNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.previousQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.adjustedQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.newQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.unitCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.totalValueFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<AdjustmentType>>(
    () => EnumOptionCubit<AdjustmentType>(),
    instanceName: InventoryAdjustmentDIKeys.adjustmentTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<AdjustmentReason>>(
    () => EnumOptionCubit<AdjustmentReason>(),
    instanceName: InventoryAdjustmentDIKeys.reasonFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: InventoryAdjustmentDIKeys.notesFieldCubit,
  );

  // 🛠 Managers
  // 📋 InventoryAdjustment Form Manager
  sl.registerLazySingleton<InventoryAdjustmentFormManager>(
    () => InventoryAdjustmentFormManager(
      variantNameFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.variantNameFieldCubit),
      batchNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.batchNumberFieldCubit),
      previousQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.previousQuantityFieldCubit),
      adjustedQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.adjustedQuantityFieldCubit),
      newQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.newQuantityFieldCubit),
      unitCostFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.unitCostFieldCubit),
      totalValueFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.totalValueFieldCubit),
      adjustmentTypeFieldCubit: sl<EnumOptionCubit<AdjustmentType>>(
        instanceName: InventoryAdjustmentDIKeys.adjustmentTypeFieldCubit,
      ),
      reasonFieldCubit: sl<EnumOptionCubit<AdjustmentReason>>(
        instanceName: InventoryAdjustmentDIKeys.reasonFieldCubit,
      ),
      notesFieldCubit: sl<TextFieldCubit>(
          instanceName: InventoryAdjustmentDIKeys.notesFieldCubit),
    ),
  );
}
