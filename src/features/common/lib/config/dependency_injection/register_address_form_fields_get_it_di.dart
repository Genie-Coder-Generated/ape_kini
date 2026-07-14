import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:common/constants/address_di_keys.dart';
import 'package:common/applications/managers/address_form_manager.dart';

import 'package:location_reader/location_reader.dart';

void registerAddressFormFieldsGetItDI() {
  // 🎯 Address Form Field Cubits

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: AddressDIKeys.locationPickerCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.streetFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.cityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.stateFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.areaFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.postalCodeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: AddressDIKeys.countryFieldCubit,
  );

  // 🛠 Managers
  // 📋 Address Form Manager
  sl.registerLazySingleton<AddressFormManager>(
    () => AddressFormManager(
      locationPickerCubit: sl<LocationPickerCubit>(
          instanceName: AddressDIKeys.locationPickerCubit),
      streetFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.streetFieldCubit),
      cityFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.cityFieldCubit),
      stateFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.stateFieldCubit),
      areaFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.areaFieldCubit),
      postalCodeFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.postalCodeFieldCubit),
      countryFieldCubit:
          sl<TextFieldCubit>(instanceName: AddressDIKeys.countryFieldCubit),
    ),
  );
}
