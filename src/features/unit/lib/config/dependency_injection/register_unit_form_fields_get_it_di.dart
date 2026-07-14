import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:unit/constants/unit_di_keys.dart';
import 'package:unit/applications/managers/unit_form_manager.dart';

void registerUnitFormFieldsGetItDI() {
  // 🎯 Unit Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UnitDIKeys.unitNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UnitDIKeys.shortNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: UnitDIKeys.conversionFactorFieldCubit,
  );

  // 🛠 Managers
  // 📋 Unit Form Manager
  sl.registerLazySingleton<UnitFormManager>(
    () => UnitFormManager(
      unitNameFieldCubit:
          sl<TextFieldCubit>(instanceName: UnitDIKeys.unitNameFieldCubit),
      shortNameFieldCubit:
          sl<TextFieldCubit>(instanceName: UnitDIKeys.shortNameFieldCubit),
      conversionFactorFieldCubit: sl<TextFieldCubit>(
          instanceName: UnitDIKeys.conversionFactorFieldCubit),
    ),
  );
}
