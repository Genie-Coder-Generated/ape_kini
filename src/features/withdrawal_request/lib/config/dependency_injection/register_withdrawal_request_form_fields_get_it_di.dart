import 'package:withdrawal_request/data/enums/withdrawal_method.dart';

import 'package:withdrawal_request/data/enums/withdrawal_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:withdrawal_request/constants/withdrawal_request_di_keys.dart';
import 'package:withdrawal_request/applications/managers/withdrawal_request_form_manager.dart';

void registerWithdrawalRequestFormFieldsGetItDI() {
  // 🎯 WithdrawalRequest Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WithdrawalRequestDIKeys.accountNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: WithdrawalRequestDIKeys.amountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: WithdrawalRequestDIKeys.processedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<WithdrawalMethod>>(
    () => EnumOptionCubit<WithdrawalMethod>(),
    instanceName: WithdrawalRequestDIKeys.paymentMethodFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<WithdrawalStatus>>(
    () => EnumOptionCubit<WithdrawalStatus>(),
    instanceName: WithdrawalRequestDIKeys.statusFieldCubit,
  );

  // 🛠 Managers
  // 📋 WithdrawalRequest Form Manager
  sl.registerLazySingleton<WithdrawalRequestFormManager>(
    () => WithdrawalRequestFormManager(
      accountNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalRequestDIKeys.accountNumberFieldCubit),
      amountFieldCubit: sl<TextFieldCubit>(
          instanceName: WithdrawalRequestDIKeys.amountFieldCubit),
      processedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: WithdrawalRequestDIKeys.processedAtFieldCubit),
      paymentMethodFieldCubit: sl<EnumOptionCubit<WithdrawalMethod>>(
        instanceName: WithdrawalRequestDIKeys.paymentMethodFieldCubit,
      ),
      statusFieldCubit: sl<EnumOptionCubit<WithdrawalStatus>>(
        instanceName: WithdrawalRequestDIKeys.statusFieldCubit,
      ),
    ),
  );
}
