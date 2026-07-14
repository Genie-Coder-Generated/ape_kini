import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch/constants/batch_di_keys.dart';
import 'package:batch/applications/managers/batch_form_manager.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

void registerBatchFormFieldsGetItDI() {
  // 🎯 Batch Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: BatchDIKeys.purchaseQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: BatchDIKeys.purchaseCostTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.vatAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.transportCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.handlingCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.totalCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.purchaseCostPerUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.baseUnitCostFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.purchaseQuantityInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: BatchDIKeys.remainingQuantityInBaseUnitFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: BatchDIKeys.expiredDateFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: BatchDIKeys.lastSoldAtFieldCubit,
  );

  // 🛠 Managers
  // 📋 Batch Form Manager
  sl.registerLazySingleton<BatchFormManager>(
    () => BatchFormManager(
      purchaseQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchDIKeys.purchaseQuantityFieldCubit),
      purchaseCostTotalFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchDIKeys.purchaseCostTotalFieldCubit),
      vatAmountFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchDIKeys.vatAmountFieldCubit),
      transportCostFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchDIKeys.transportCostFieldCubit),
      handlingCostFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchDIKeys.handlingCostFieldCubit),
      totalCostFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchDIKeys.totalCostFieldCubit),
      purchaseCostPerUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchDIKeys.purchaseCostPerUnitFieldCubit),
      baseUnitCostFieldCubit:
          sl<TextFieldCubit>(instanceName: BatchDIKeys.baseUnitCostFieldCubit),
      purchaseQuantityInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchDIKeys.purchaseQuantityInBaseUnitFieldCubit),
      remainingQuantityInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName: BatchDIKeys.remainingQuantityInBaseUnitFieldCubit),
      expiredDateFieldCubit:
          sl<DateTimeCubit>(instanceName: BatchDIKeys.expiredDateFieldCubit),
      lastSoldAtFieldCubit:
          sl<DateTimeCubit>(instanceName: BatchDIKeys.lastSoldAtFieldCubit),
      purchaseUnitFormManager: sl<SellingUnitFormManager>(),
    ),
  );
}
