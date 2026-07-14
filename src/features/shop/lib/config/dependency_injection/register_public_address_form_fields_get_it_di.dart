import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/public_address_di_keys.dart';
import 'package:shop/applications/managers/public_address_form_manager.dart';

void registerPublicAddressFormFieldsGetItDI() {
  // 🎯 PublicAddress Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicAddressDIKeys.areaFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicAddressDIKeys.cityFieldCubit,
  );

  // 🛠 Managers
  // 📋 PublicAddress Form Manager
  sl.registerLazySingleton<PublicAddressFormManager>(
    () => PublicAddressFormManager(
      areaFieldCubit:
          sl<TextFieldCubit>(instanceName: PublicAddressDIKeys.areaFieldCubit),
      cityFieldCubit:
          sl<TextFieldCubit>(instanceName: PublicAddressDIKeys.cityFieldCubit),
    ),
  );
}
