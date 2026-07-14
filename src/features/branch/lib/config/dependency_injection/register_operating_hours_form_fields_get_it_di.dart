import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:branch/constants/operating_hours_di_keys.dart';
import 'package:branch/applications/managers/operating_hours_form_manager.dart';

void registerOperatingHoursFormFieldsGetItDI() {
  // 🎯 OperatingHours Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OperatingHoursDIKeys.dayFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OperatingHoursDIKeys.openTimeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OperatingHoursDIKeys.closeTimeFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: OperatingHoursDIKeys.isClosedSwitchCubit,
  );

  // 🛠 Managers
  // 📋 OperatingHours Form Manager
  sl.registerLazySingleton<OperatingHoursFormManager>(
    () => OperatingHoursFormManager(
      dayFieldCubit:
          sl<TextFieldCubit>(instanceName: OperatingHoursDIKeys.dayFieldCubit),
      openTimeFieldCubit: sl<TextFieldCubit>(
          instanceName: OperatingHoursDIKeys.openTimeFieldCubit),
      closeTimeFieldCubit: sl<TextFieldCubit>(
          instanceName: OperatingHoursDIKeys.closeTimeFieldCubit),
      isClosedSwitchCubit: sl<SwitchCubit>(
          instanceName: OperatingHoursDIKeys.isClosedSwitchCubit),
    ),
  );
}
