import 'package:shop/data/enums/seller_type.dart';

import 'package:payment/data/enums/payment_purpose.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment/constants/payment_di_keys.dart';
import 'package:payment/applications/managers/payment_form_manager.dart';

void registerPaymentFormFieldsGetItDI() {
  // 🎯 Payment Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentDIKeys.amountFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SellerType>>(
    () => EnumOptionCubit<SellerType>(),
    instanceName: PaymentDIKeys.sellerTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentPurpose>>(
    () => EnumOptionCubit<PaymentPurpose>(),
    instanceName: PaymentDIKeys.purposeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentStatus>>(
    () => EnumOptionCubit<PaymentStatus>(),
    instanceName: PaymentDIKeys.paymentStatusFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentDIKeys.referenceLabelFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentDIKeys.currencyFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PaymentDIKeys.invoiceUrlFieldCubit,
  );

  // 🛠 Managers
  // 📋 Payment Form Manager
  sl.registerLazySingleton<PaymentFormManager>(
    () => PaymentFormManager(
      amountFieldCubit:
          sl<TextFieldCubit>(instanceName: PaymentDIKeys.amountFieldCubit),
      sellerTypeFieldCubit: sl<EnumOptionCubit<SellerType>>(
        instanceName: PaymentDIKeys.sellerTypeFieldCubit,
      ),
      purposeFieldCubit: sl<EnumOptionCubit<PaymentPurpose>>(
        instanceName: PaymentDIKeys.purposeFieldCubit,
      ),
      paymentStatusFieldCubit: sl<EnumOptionCubit<PaymentStatus>>(
        instanceName: PaymentDIKeys.paymentStatusFieldCubit,
      ),
      referenceLabelFieldCubit: sl<TextFieldCubit>(
          instanceName: PaymentDIKeys.referenceLabelFieldCubit),
      currencyFieldCubit:
          sl<TextFieldCubit>(instanceName: PaymentDIKeys.currencyFieldCubit),
      invoiceUrlFieldCubit:
          sl<TextFieldCubit>(instanceName: PaymentDIKeys.invoiceUrlFieldCubit),
    ),
  );
}
