import 'package:shift/data/enums/shift_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shift/constants/shift_di_keys.dart';
import 'package:shift/applications/managers/shift_form_manager.dart';

void registerShiftFormFieldsGetItDI() {
  // 🎯 Shift Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftDIKeys.zoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftDIKeys.totalDeliveriesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftDIKeys.totalEarningsFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShiftDIKeys.totalHoursFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ShiftDIKeys.shiftDateFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ShiftDIKeys.startTimeFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ShiftDIKeys.endTimeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ShiftStatus>>(
    () => EnumOptionCubit<ShiftStatus>(),
    instanceName: ShiftDIKeys.statusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Shift Form Manager
  sl.registerLazySingleton<ShiftFormManager>(
    () => ShiftFormManager(
      zoneFieldCubit:
          sl<TextFieldCubit>(instanceName: ShiftDIKeys.zoneFieldCubit),
      totalDeliveriesFieldCubit: sl<TextFieldCubit>(
          instanceName: ShiftDIKeys.totalDeliveriesFieldCubit),
      totalEarningsFieldCubit:
          sl<TextFieldCubit>(instanceName: ShiftDIKeys.totalEarningsFieldCubit),
      totalHoursFieldCubit:
          sl<TextFieldCubit>(instanceName: ShiftDIKeys.totalHoursFieldCubit),
      shiftDateFieldCubit:
          sl<DateTimeCubit>(instanceName: ShiftDIKeys.shiftDateFieldCubit),
      startTimeFieldCubit:
          sl<DateTimeCubit>(instanceName: ShiftDIKeys.startTimeFieldCubit),
      endTimeFieldCubit:
          sl<DateTimeCubit>(instanceName: ShiftDIKeys.endTimeFieldCubit),
      statusFieldCubit: sl<EnumOptionCubit<ShiftStatus>>(
        instanceName: ShiftDIKeys.statusFieldCubit,
      ),
    ),
  );
}
