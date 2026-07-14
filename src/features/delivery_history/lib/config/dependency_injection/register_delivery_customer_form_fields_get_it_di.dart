import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_history/constants/delivery_customer_di_keys.dart';
import 'package:delivery_history/applications/managers/delivery_customer_form_manager.dart';

import 'package:location_reader/location_reader.dart';

void registerDeliveryCustomerFormFieldsGetItDI() {
  // 🎯 DeliveryCustomer Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryCustomerDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryCustomerDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: DeliveryCustomerDIKeys.locationPickerCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryCustomerDIKeys.addressFieldCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryCustomer Form Manager
  sl.registerLazySingleton<DeliveryCustomerFormManager>(
    () => DeliveryCustomerFormManager(
      nameFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryCustomerDIKeys.nameFieldCubit),
      phoneFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryCustomerDIKeys.phoneFieldCubit),
      locationPickerCubit: sl<LocationPickerCubit>(
          instanceName: DeliveryCustomerDIKeys.locationPickerCubit),
      addressFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryCustomerDIKeys.addressFieldCubit),
    ),
  );
}
