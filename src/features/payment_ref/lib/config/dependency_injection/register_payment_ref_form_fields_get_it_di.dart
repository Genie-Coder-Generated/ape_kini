import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment_ref/constants/payment_ref_di_keys.dart';
import 'package:payment_ref/applications/managers/payment_ref_form_manager.dart';

void registerPaymentRefFormFieldsGetItDI() {
  // 🎯 PaymentRef Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentRefDIKeys.paymentIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentRefDIKeys.referenceIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentRefDIKeys.referenceLabelFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentRefDIKeys.amountFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentPurpose>>(
    () => EnumOptionCubit<PaymentPurpose>(),
    instanceName: PaymentRefDIKeys.purposeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentStatus>>(
    () => EnumOptionCubit<PaymentStatus>(),
    instanceName: PaymentRefDIKeys.paymentStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 PaymentRef Form Manager
  sl.registerLazySingleton<PaymentRefFormManager>(
    () => PaymentRefFormManager(
      paymentIdFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentRefDIKeys.paymentIdFieldCubit),
      referenceIdFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentRefDIKeys.referenceIdFieldCubit),
      referenceLabelFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentRefDIKeys.referenceLabelFieldCubit),
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: PaymentRefDIKeys.amountFieldCubit),
      purposeFieldCubit: sl<EnumOptionCubit<PaymentPurpose>>(
        instanceName: PaymentRefDIKeys.purposeFieldCubit,
      ),
      paymentStatusFieldCubit: sl<EnumOptionCubit<PaymentStatus>>(
        instanceName: PaymentRefDIKeys.paymentStatusFieldCubit,
      ),
    ),
  );
}
