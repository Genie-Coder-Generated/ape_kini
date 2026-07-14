import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:supplier/constants/supplier_di_keys.dart';
import 'package:supplier/applications/managers/supplier_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerSupplierFormFieldsGetItDI() {
  // 🎯 Supplier Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierDIKeys.companyNameFieldCubit,
  );

  // 🛠 Managers
  // 📋 Supplier Form Manager
  sl.registerLazySingleton<SupplierFormManager>(
    () => SupplierFormManager(
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: SupplierDIKeys.nameFieldCubit),
      companyNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierDIKeys.companyNameFieldCubit),
      companyAddressFormManager: sl<AddressFormManager>(),
    ),
  );
}
