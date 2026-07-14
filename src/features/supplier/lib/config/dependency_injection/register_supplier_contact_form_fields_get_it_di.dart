import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:supplier/constants/supplier_contact_di_keys.dart';
import 'package:supplier/applications/managers/supplier_contact_form_manager.dart';

void registerSupplierContactFormFieldsGetItDI() {
  // 🎯 SupplierContact Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierContactDIKeys.contactPersonFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierContactDIKeys.designationFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierContactDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierContactDIKeys.phoneFieldCubit,
  );

  // 🛠 Managers
  // 📋 SupplierContact Form Manager
  sl.registerLazySingleton<SupplierContactFormManager>(
    () => SupplierContactFormManager(
      contactPersonFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierContactDIKeys.contactPersonFieldCubit),
      designationFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierContactDIKeys.designationFieldCubit),
      emailFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierContactDIKeys.emailFieldCubit),
      phoneFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierContactDIKeys.phoneFieldCubit),
    ),
  );
}
