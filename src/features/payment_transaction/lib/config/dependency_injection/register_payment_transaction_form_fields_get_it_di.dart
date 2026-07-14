import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment_transaction/data/enums/payment_gateway.dart';

import 'package:payment_transaction/data/enums/transaction_status.dart';

import 'package:payment_transaction/data/enums/verification_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment_transaction/constants/payment_transaction_di_keys.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_form_manager.dart';

void registerPaymentTransactionFormFieldsGetItDI() {
  // 🎯 PaymentTransaction Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.gatewayPaymentIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.senderNumberFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.amountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.gatewayFeeAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.netReceivedAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.attemptCountFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: PaymentTransactionDIKeys.verifiedAtFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: PaymentTransactionDIKeys.completedAtFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentMethod>>(
    () => EnumOptionCubit<PaymentMethod>(),
    instanceName: PaymentTransactionDIKeys.paymentMethodFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentGateway>>(
    () => EnumOptionCubit<PaymentGateway>(),
    instanceName: PaymentTransactionDIKeys.gatewayFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<TransactionStatus>>(
    () => EnumOptionCubit<TransactionStatus>(),
    instanceName: PaymentTransactionDIKeys.transactionStatusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<VerificationStatus>>(
    () => EnumOptionCubit<VerificationStatus>(),
    instanceName: PaymentTransactionDIKeys.verificationStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentTransactionDIKeys.failureReasonFieldCubit,
  );

  // 🛠 Managers
  // 📋 PaymentTransaction Form Manager
  sl.registerLazySingleton<PaymentTransactionFormManager>(
    () => PaymentTransactionFormManager(
      gatewayPaymentIdFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.gatewayPaymentIdFieldCubit),
      senderNumberFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.senderNumberFieldCubit),
      amountFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.amountFieldCubit),
      gatewayFeeAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.gatewayFeeAmountFieldCubit),
      netReceivedAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.netReceivedAmountFieldCubit),
      attemptCountFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.attemptCountFieldCubit),
      verifiedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: PaymentTransactionDIKeys.verifiedAtFieldCubit),
      completedAtFieldCubit: sl<DateTimeCubit>(
          instanceName: PaymentTransactionDIKeys.completedAtFieldCubit),
      paymentMethodFieldCubit: sl<EnumOptionCubit<PaymentMethod>>(
        instanceName: PaymentTransactionDIKeys.paymentMethodFieldCubit,
      ),
      gatewayFieldCubit: sl<EnumOptionCubit<PaymentGateway>>(
        instanceName: PaymentTransactionDIKeys.gatewayFieldCubit,
      ),
      transactionStatusFieldCubit: sl<EnumOptionCubit<TransactionStatus>>(
        instanceName: PaymentTransactionDIKeys.transactionStatusFieldCubit,
      ),
      verificationStatusFieldCubit: sl<EnumOptionCubit<VerificationStatus>>(
        instanceName: PaymentTransactionDIKeys.verificationStatusFieldCubit,
      ),
      failureReasonFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentTransactionDIKeys.failureReasonFieldCubit),
    ),
  );
}
