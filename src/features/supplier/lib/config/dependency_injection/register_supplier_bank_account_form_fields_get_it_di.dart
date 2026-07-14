import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:supplier/constants/supplier_bank_account_di_keys.dart';
import 'package:supplier/applications/managers/supplier_bank_account_form_manager.dart';

void registerSupplierBankAccountFormFieldsGetItDI() {
  // 🎯 SupplierBankAccount Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierBankAccountDIKeys.accountNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierBankAccountDIKeys.accountNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierBankAccountDIKeys.bankNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierBankAccountDIKeys.branchNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SupplierBankAccountDIKeys.routingNumberFieldCubit,
  );

  // 🛠 Managers
  // 📋 SupplierBankAccount Form Manager
  sl.registerLazySingleton<SupplierBankAccountFormManager>(
    () => SupplierBankAccountFormManager(
      accountNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierBankAccountDIKeys.accountNameFieldCubit),
      accountNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierBankAccountDIKeys.accountNumberFieldCubit),
      bankNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierBankAccountDIKeys.bankNameFieldCubit),
      branchNameFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierBankAccountDIKeys.branchNameFieldCubit),
      routingNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: SupplierBankAccountDIKeys.routingNumberFieldCubit),
    ),
  );
}
