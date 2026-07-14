import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:common/constants/profile_di_keys.dart';
import 'package:common/applications/managers/profile_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerProfileFormFieldsGetItDI() {
  // 🎯 Profile Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ProfileDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProfileDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProfileDIKeys.phoneFieldCubit,
  );

  // 🛠 Managers
  // 📋 Profile Form Manager
  sl.registerLazySingleton<ProfileFormManager>(
    () => ProfileFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: ProfileDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: ProfileDIKeys.nameFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: ProfileDIKeys.phoneFieldCubit),
      addressFormManager: sl<AddressFormManager>(),
    ),
  );
}
