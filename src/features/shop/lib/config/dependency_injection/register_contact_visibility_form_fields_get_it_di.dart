import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/contact_visibility_di_keys.dart';
import 'package:shop/applications/managers/contact_visibility_form_manager.dart';

void registerContactVisibilityFormFieldsGetItDI() {
  // 🎯 ContactVisibility Form Field Cubits

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ContactVisibilityDIKeys.showPhoneSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ContactVisibilityDIKeys.showEmailSwitchCubit,
  );

  // 🛠 Managers
  // 📋 ContactVisibility Form Manager
  sl.registerLazySingleton<ContactVisibilityFormManager>(
    () => ContactVisibilityFormManager(
      showPhoneSwitchCubit: sl<SwitchCubit>(
          instanceName: ContactVisibilityDIKeys.showPhoneSwitchCubit),
      showEmailSwitchCubit: sl<SwitchCubit>(
          instanceName: ContactVisibilityDIKeys.showEmailSwitchCubit),
    ),
  );
}
