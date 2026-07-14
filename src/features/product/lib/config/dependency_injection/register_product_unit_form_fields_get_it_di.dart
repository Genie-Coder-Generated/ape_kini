import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/product_unit_di_keys.dart';
import 'package:product/applications/managers/product_unit_form_manager.dart';

void registerProductUnitFormFieldsGetItDI() {
  // 🎯 ProductUnit Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductUnitDIKeys.conversionFactorFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductUnitDIKeys.nameFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductUnit Form Manager
  sl.registerLazySingleton<ProductUnitFormManager>(
    () => ProductUnitFormManager(
      conversionFactorFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductUnitDIKeys.conversionFactorFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductUnitDIKeys.nameFieldCubit),
    ),
  );
}
