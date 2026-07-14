import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cart/constants/cart_di_keys.dart';
import 'package:cart/applications/managers/cart_form_manager.dart';

void registerCartFormFieldsGetItDI() {
  // 🎯 Cart Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartDIKeys.grandTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartDIKeys.subTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartDIKeys.discountTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartDIKeys.vatTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartDIKeys.deliveryChargeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentMethod>>(
    () => EnumOptionCubit<PaymentMethod>(),
    instanceName: CartDIKeys.paymentMethodFieldCubit,
  );

  // 🛠 Managers
  // 📋 Cart Form Manager
  sl.registerLazySingleton<CartFormManager>(
    () => CartFormManager(
      grandTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartDIKeys.grandTotalFieldCubit),
      subTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartDIKeys.subTotalFieldCubit),
      discountTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartDIKeys.discountTotalFieldCubit),
      vatTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartDIKeys.vatTotalFieldCubit),
      deliveryChargeFieldCubit:
          sl<TextFieldCubit>(instanceName: CartDIKeys.deliveryChargeFieldCubit),
      paymentMethodFieldCubit: sl<EnumOptionCubit<PaymentMethod>>(
        instanceName: CartDIKeys.paymentMethodFieldCubit,
      ),
    ),
  );
}
