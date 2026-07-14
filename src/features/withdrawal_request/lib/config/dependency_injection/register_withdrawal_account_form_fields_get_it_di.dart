import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:withdrawal_request/constants/withdrawal_account_di_keys.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_account_form_manager.dart';

void registerWithdrawalAccountFormFieldsGetItDI() {
  // 🎯 WithdrawalAccount Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalAccountDIKeys.accountHolderNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalAccountDIKeys.accountNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalAccountDIKeys.bankNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalAccountDIKeys.branchNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalAccountDIKeys.routingNumberFieldCubit,
  );

  // 🛠 Managers
  // 📋 WithdrawalAccount Form Manager
  sl.registerLazySingleton<WithdrawalAccountFormManager>(
    () => WithdrawalAccountFormManager(
      accountHolderNameFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalAccountDIKeys.accountHolderNameFieldCubit),
      accountNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalAccountDIKeys.accountNumberFieldCubit),
      bankNameFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalAccountDIKeys.bankNameFieldCubit),
      branchNameFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalAccountDIKeys.branchNameFieldCubit),
      routingNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalAccountDIKeys.routingNumberFieldCubit),
    ),
  );
}
