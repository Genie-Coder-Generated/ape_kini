import 'package:refund_transaction/data/enums/refund_reason.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:refund_transaction/constants/refund_transaction_di_keys.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_form_manager.dart';

void registerRefundTransactionFormFieldsGetItDI() {
  // 🎯 RefundTransaction Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName:
        RefundTransactionDIKeys.quantityRefundedInSellingUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.quantityRefundedInBaseUnitFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.refundSubtotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.refundDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.refundVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.refundAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.profitReversedFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: RefundTransactionDIKeys.isRestockedSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<RefundReason>>(
    () => EnumOptionCubit<RefundReason>(),
    instanceName: RefundTransactionDIKeys.refundReasonFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RefundTransactionDIKeys.commentFieldCubit,
  );

  // 🛠 Managers
  // 📋 RefundTransaction Form Manager
  sl.registerLazySingleton<RefundTransactionFormManager>(
    () => RefundTransactionFormManager(
      quantityRefundedInSellingUnitFieldCubit: sl<TextFieldCubit>(
          instanceName:
              RefundTransactionDIKeys.quantityRefundedInSellingUnitFieldCubit),
      quantityRefundedInBaseUnitFieldCubit: sl<TextFieldCubit>(
          instanceName:
              RefundTransactionDIKeys.quantityRefundedInBaseUnitFieldCubit),
      refundSubtotalFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.refundSubtotalFieldCubit),
      refundDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.refundDiscountFieldCubit),
      refundVatFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.refundVatFieldCubit),
      refundAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.refundAmountFieldCubit),
      profitReversedFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.profitReversedFieldCubit),
      isRestockedSwitchCubit: sl<SwitchCubit>(
          instanceName: RefundTransactionDIKeys.isRestockedSwitchCubit),
      refundReasonFieldCubit: sl<EnumOptionCubit<RefundReason>>(
        instanceName: RefundTransactionDIKeys.refundReasonFieldCubit,
      ),
      commentFieldCubit: sl<TextFieldCubit>(
          instanceName: RefundTransactionDIKeys.commentFieldCubit),
    ),
  );
}
