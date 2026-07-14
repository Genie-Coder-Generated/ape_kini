import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/contact_di_keys.dart';
import 'package:shop/applications/managers/contact_form_manager.dart';

void registerContactFormFieldsGetItDI() {
  // 🎯 Contact Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ContactDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ContactDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ContactDIKeys.websiteUrlFieldCubit,
  );

  // 🛠 Managers
  // 📋 Contact Form Manager
  sl.registerLazySingleton<ContactFormManager>(
    () => ContactFormManager(
      emailFieldCubit:
          sl<TextFieldCubit>(instanceName: ContactDIKeys.emailFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: ContactDIKeys.phoneFieldCubit),
      websiteUrlFieldCubit:
          sl<TextFieldCubit>(instanceName: ContactDIKeys.websiteUrlFieldCubit),
    ),
  );
}
