import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:activity_log/constants/activity_log_di_keys.dart';
import 'package:activity_log/applications/managers/activity_log_form_manager.dart';

void registerActivityLogFormFieldsGetItDI() {
  // 🎯 ActivityLog Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ActivityLogDIKeys.actionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ActivityLogDIKeys.entityTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ActivityLogDIKeys.ipAddressFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ActivityLogDIKeys.changesFieldCubit,
  );

  // 🛠 Managers
  // 📋 ActivityLog Form Manager
  sl.registerLazySingleton<ActivityLogFormManager>(
    () => ActivityLogFormManager(
      actionFieldCubit:
          sl<TextFieldCubit>(instanceName: ActivityLogDIKeys.actionFieldCubit),
      entityTypeFieldCubit: sl<TextFieldCubit>(
          instanceName: ActivityLogDIKeys.entityTypeFieldCubit),
      ipAddressFieldCubit: sl<TextFieldCubit>(
          instanceName: ActivityLogDIKeys.ipAddressFieldCubit),
      changesFieldCubit:
          sl<TextFieldCubit>(instanceName: ActivityLogDIKeys.changesFieldCubit),
    ),
  );
}
