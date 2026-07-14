import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:activity_log/constants/audit_log_change_di_keys.dart';
import 'package:activity_log/applications/managers/audit_log_change_form_manager.dart';

void registerAuditLogChangeFormFieldsGetItDI() {
  // 🎯 AuditLogChange Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AuditLogChangeDIKeys.fieldNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AuditLogChangeDIKeys.oldValueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AuditLogChangeDIKeys.newValueFieldCubit,
  );

  // 🛠 Managers
  // 📋 AuditLogChange Form Manager
  sl.registerLazySingleton<AuditLogChangeFormManager>(
    () => AuditLogChangeFormManager(
      fieldNameFieldCubit: sl<TextFieldCubit>(
          instanceName: AuditLogChangeDIKeys.fieldNameFieldCubit),
      oldValueFieldCubit: sl<TextFieldCubit>(
          instanceName: AuditLogChangeDIKeys.oldValueFieldCubit),
      newValueFieldCubit: sl<TextFieldCubit>(
          instanceName: AuditLogChangeDIKeys.newValueFieldCubit),
    ),
  );
}
