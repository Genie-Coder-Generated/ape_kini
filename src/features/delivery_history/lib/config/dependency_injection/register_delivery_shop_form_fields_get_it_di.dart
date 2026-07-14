import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_history/constants/delivery_shop_di_keys.dart';
import 'package:delivery_history/applications/managers/delivery_shop_form_manager.dart';

import 'package:location_reader/location_reader.dart';

void registerDeliveryShopFormFieldsGetItDI() {
  // 🎯 DeliveryShop Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryShopDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryShopDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: DeliveryShopDIKeys.locationPickerCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DeliveryShopDIKeys.addressFieldCubit,
  );

  // 🛠 Managers
  // 📋 DeliveryShop Form Manager
  sl.registerLazySingleton<DeliveryShopFormManager>(
    () => DeliveryShopFormManager(
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: DeliveryShopDIKeys.nameFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: DeliveryShopDIKeys.phoneFieldCubit),
      locationPickerCubit: sl<LocationPickerCubit>(
          instanceName: DeliveryShopDIKeys.locationPickerCubit),
      addressFieldCubit: sl<TextFieldCubit>(
          instanceName: DeliveryShopDIKeys.addressFieldCubit),
    ),
  );
}
