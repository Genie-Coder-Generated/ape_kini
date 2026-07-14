import 'package:rider/data/enums/vehicle_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:rider/constants/rider_di_keys.dart';
import 'package:rider/applications/managers/rider_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerRiderFormFieldsGetItDI() {
  // 🎯 Rider Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: RiderDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RiderDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RiderDIKeys.vehicleNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PhoneNumberValidator>(),
    ),
    instanceName: RiderDIKeys.phoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RiderDIKeys.currentOrdersFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RiderDIKeys.completedDeliveriesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RiderDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: RiderDIKeys.isAvailableSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<VehicleType>>(
    () => EnumOptionCubit<VehicleType>(),
    instanceName: RiderDIKeys.vehicleTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Rider Form Manager
  sl.registerLazySingleton<RiderFormManager>(
    () => RiderFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: RiderDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: RiderDIKeys.nameFieldCubit),
      vehicleNumberFieldCubit:
          sl<TextFieldCubit>(instanceName: RiderDIKeys.vehicleNumberFieldCubit),
      phoneFieldCubit:
          sl<TextFieldCubit>(instanceName: RiderDIKeys.phoneFieldCubit),
      currentOrdersFieldCubit:
          sl<TextFieldCubit>(instanceName: RiderDIKeys.currentOrdersFieldCubit),
      completedDeliveriesFieldCubit: sl<TextFieldCubit>(
          instanceName: RiderDIKeys.completedDeliveriesFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: RiderDIKeys.ratingFieldCubit),
      isAvailableSwitchCubit:
          sl<SwitchCubit>(instanceName: RiderDIKeys.isAvailableSwitchCubit),
      addressFormManager: sl<AddressFormManager>(),
      vehicleTypeFieldCubit: sl<EnumOptionCubit<VehicleType>>(
        instanceName: RiderDIKeys.vehicleTypeFieldCubit,
      ),
    ),
  );
}
