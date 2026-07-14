import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_address/constants/delivery_address_di_keys.dart';
import 'package:delivery_address/applications/managers/delivery_address_form_manager.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerDeliveryAddressFormFieldsGetItDI() {
  // 🎯 DeliveryAddress Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryAddressDIKeys.labelFieldCubit,
  );

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: DeliveryAddressDIKeys.locationPickerCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryAddress Form Manager
  sl.registerLazySingleton<DeliveryAddressFormManager>(
    () => DeliveryAddressFormManager(
      labelFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryAddressDIKeys.labelFieldCubit),
      locationPickerCubit: sl<LocationPickerCubit>(
          instanceName: DeliveryAddressDIKeys.locationPickerCubit),
      addressFormManager: sl<AddressFormManager>(),
    ),
  );
}
