import 'package:user/data/enums/gender.dart';

import 'package:customer/data/enums/customer_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:customer/constants/customer_di_keys.dart';
import 'package:customer/applications/managers/customer_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerCustomerFormFieldsGetItDI() {
  // 🎯 Customer Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: CustomerDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.totalDueFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<EmailValidator>(),
    ),
    instanceName: CustomerDIKeys.emailFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PhoneNumberValidator>(),
    ),
    instanceName: CustomerDIKeys.phoneNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.totalPaidFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.totalPurchasesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: CustomerDIKeys.permittedDueAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.loyaltyPointsFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CustomerDIKeys.dateOfBirthFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: CustomerDIKeys.lastPurchaseDateFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<Gender>>(
    () => EnumOptionCubit<Gender>(),
    instanceName: CustomerDIKeys.genderFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<CustomerType>>(
    () => EnumOptionCubit<CustomerType>(),
    instanceName: CustomerDIKeys.customerTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CustomerDIKeys.notesFieldCubit,
  );

  // 🛠 Managers
  // 📋 Customer Form Manager
  sl.registerLazySingleton<CustomerFormManager>(
    () => CustomerFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: CustomerDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: CustomerDIKeys.nameFieldCubit),
      totalDueFieldCubit:
          sl<TextFieldCubit>(instanceName: CustomerDIKeys.totalDueFieldCubit),
      emailFieldCubit:
          sl<TextFieldCubit>(instanceName: CustomerDIKeys.emailFieldCubit),
      phoneNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: CustomerDIKeys.phoneNumberFieldCubit),
      totalPaidFieldCubit:
          sl<TextFieldCubit>(instanceName: CustomerDIKeys.totalPaidFieldCubit),
      totalPurchasesFieldCubit: sl<TextFieldCubit>(
          instanceName: CustomerDIKeys.totalPurchasesFieldCubit),
      permittedDueAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: CustomerDIKeys.permittedDueAmountFieldCubit),
      loyaltyPointsFieldCubit: sl<TextFieldCubit>(
          instanceName: CustomerDIKeys.loyaltyPointsFieldCubit),
      dateOfBirthFieldCubit:
          sl<DateTimeCubit>(instanceName: CustomerDIKeys.dateOfBirthFieldCubit),
      lastPurchaseDateFieldCubit: sl<DateTimeCubit>(
          instanceName: CustomerDIKeys.lastPurchaseDateFieldCubit),
      addressFormManager: sl<AddressFormManager>(),
      genderFieldCubit: sl<EnumOptionCubit<Gender>>(
        instanceName: CustomerDIKeys.genderFieldCubit,
      ),
      customerTypeFieldCubit: sl<EnumOptionCubit<CustomerType>>(
        instanceName: CustomerDIKeys.customerTypeFieldCubit,
      ),
      notesFieldCubit:
          sl<TextFieldCubit>(instanceName: CustomerDIKeys.notesFieldCubit),
    ),
  );
}
