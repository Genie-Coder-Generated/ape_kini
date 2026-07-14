import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shift/constants/shift_break_di_keys.dart';
import 'package:shift/applications/managers/shift_break_form_manager.dart';

void registerShiftBreakFormFieldsGetItDI() {
  // 🎯 ShiftBreak Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftBreakDIKeys.reasonFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftBreakDIKeys.durationFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ShiftBreakDIKeys.breakStartFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ShiftBreakDIKeys.breakEndFieldCubit,
  );

  // 🛠 Managers
  // 📋 ShiftBreak Form Manager
  sl.registerLazySingleton<ShiftBreakFormManager>(
    () => ShiftBreakFormManager(
      reasonFieldCubit:
          sl<TextFieldCubit>(instanceName: ShiftBreakDIKeys.reasonFieldCubit),
      durationFieldCubit:
          sl<TextFieldCubit>(instanceName: ShiftBreakDIKeys.durationFieldCubit),
      breakStartFieldCubit: sl<DateTimeCubit>(
          instanceName: ShiftBreakDIKeys.breakStartFieldCubit),
      breakEndFieldCubit:
          sl<DateTimeCubit>(instanceName: ShiftBreakDIKeys.breakEndFieldCubit),
    ),
  );
}
