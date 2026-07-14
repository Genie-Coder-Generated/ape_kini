import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription/constants/access_control_di_keys.dart';
import 'package:subscription/applications/managers/access_control_form_manager.dart';

void registerAccessControlFormFieldsGetItDI() {
  // 🎯 AccessControl Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessControlDIKeys.readOnlyInGraceSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AccessControlDIKeys.allowExportSwitchCubit,
  );

  // 🛠 Managers
  // 📋 AccessControl Form Manager
  sl.registerLazySingleton<AccessControlFormManager>(
    () => AccessControlFormManager(
      readOnlyInGraceSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessControlDIKeys.readOnlyInGraceSwitchCubit),
      allowExportSwitchCubit: sl<SwitchCubit>(
          instanceName: AccessControlDIKeys.allowExportSwitchCubit),
    ),
  );
}
