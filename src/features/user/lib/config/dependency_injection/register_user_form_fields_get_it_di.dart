import 'package:user/data/enums/user_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:user/constants/user_di_keys.dart';
import 'package:user/applications/managers/user_form_manager.dart';

import 'package:location_reader/location_reader.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerUserFormFieldsGetItDI() {
  // 🎯 User Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: UserDIKeys.avatarUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.preferredLanguageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<EmailValidator>(),
    ),
    instanceName: UserDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PhoneNumberValidator>(),
    ),
    instanceName: UserDIKeys.mobileFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.totalPurchasesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: UserDIKeys.totalSalesFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: UserDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: UserDIKeys.isBlockedSwitchCubit,
  );

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: UserDIKeys.locationPickerCubit,
  );

  sl.registerFactory<EnumOptionCubit<UserType>>(
    () => EnumOptionCubit<UserType>(),
    instanceName: UserDIKeys.userTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 User Form Manager
  sl.registerLazySingleton<UserFormManager>(
    () => UserFormManager(
      avatarUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: UserDIKeys.avatarUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.nameFieldCubit),
      preferredLanguageFieldCubit: sl<TextFieldCubit>(
          instanceName: UserDIKeys.preferredLanguageFieldCubit),
      emailFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.emailFieldCubit),
      mobileFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.mobileFieldCubit),
      totalPurchasesFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.totalPurchasesFieldCubit),
      totalSalesFieldCubit:
          sl<TextFieldCubit>(instanceName: UserDIKeys.totalSalesFieldCubit),
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: UserDIKeys.isActiveSwitchCubit),
      isBlockedSwitchCubit:
          sl<SwitchCubit>(instanceName: UserDIKeys.isBlockedSwitchCubit),
      locationPickerCubit:
          sl<LocationPickerCubit>(instanceName: UserDIKeys.locationPickerCubit),
      addressFormManager: sl<AddressFormManager>(),
      userTypeFieldCubit: sl<EnumOptionCubit<UserType>>(
        instanceName: UserDIKeys.userTypeFieldCubit,
      ),
    ),
  );
}
