import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/stock_di_keys.dart';
import 'package:product/applications/managers/stock_form_manager.dart';

void registerStockFormFieldsGetItDI() {
  // 🎯 Stock Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: StockDIKeys.quantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: StockDIKeys.minStockAlertFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: StockDIKeys.baseUnitQuantityFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: StockDIKeys.inStockSwitchCubit,
  );

  // 🛠 Managers
  // 📋 Stock Form Manager
  sl.registerLazySingleton<StockFormManager>(
    () => StockFormManager(
      quantityFieldCubit:
          sl<TextFieldCubit>(instanceName: StockDIKeys.quantityFieldCubit),
      minStockAlertFieldCubit:
          sl<TextFieldCubit>(instanceName: StockDIKeys.minStockAlertFieldCubit),
      baseUnitQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: StockDIKeys.baseUnitQuantityFieldCubit),
      inStockSwitchCubit:
          sl<SwitchCubit>(instanceName: StockDIKeys.inStockSwitchCubit),
    ),
  );
}
