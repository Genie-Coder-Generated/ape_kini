import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:re_payment/constants/re_payment_di_keys.dart';
import 'package:re_payment/applications/managers/re_payment_form_manager.dart';

void registerRePaymentFormFieldsGetItDI() {
  // 🎯 RePayment Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: RePaymentDIKeys.receiptUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: RePaymentDIKeys.noteFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<PositiveNumberValidator>(),
    ),
    instanceName: RePaymentDIKeys.amountFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentMethod>>(
    () => EnumOptionCubit<PaymentMethod>(),
    instanceName: RePaymentDIKeys.paymentMethodFieldCubit,
  );

  // 🛠 Managers
  // 📋 RePayment Form Manager
  sl.registerLazySingleton<RePaymentFormManager>(
    () => RePaymentFormManager(
      receiptUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: RePaymentDIKeys.receiptUrlFieldCubit),
      noteFieldCubit:
          sl<TextFieldCubit>(instanceName: RePaymentDIKeys.noteFieldCubit),
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: RePaymentDIKeys.amountFieldCubit),
      paymentMethodFieldCubit: sl<EnumOptionCubit<PaymentMethod>>(
        instanceName: RePaymentDIKeys.paymentMethodFieldCubit,
      ),
    ),
  );
}
