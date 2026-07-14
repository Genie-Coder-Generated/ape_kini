import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:admin/constants/admin_di_keys.dart';
import 'package:admin/applications/managers/admin_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerAdminFormFieldsGetItDI() {
  // 🎯 Admin Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: AdminDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AdminDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PhoneNumberValidator>(),
    ),
    instanceName: AdminDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: AdminDIKeys.isAvailableSwitchCubit,
  );

  // 🛠 Managers
  // 📋 Admin Form Manager
  sl.registerLazySingleton<AdminFormManager>(
    () => AdminFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: AdminDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: AdminDIKeys.nameFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: AdminDIKeys.phoneFieldCubit),
      isAvailableSwitchCubit:
          sl<SwitchCubit>(instanceName: AdminDIKeys.isAvailableSwitchCubit),
      addressFormManager: sl<AddressFormManager>(),
    ),
  );
}
