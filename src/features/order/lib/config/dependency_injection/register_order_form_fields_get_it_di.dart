import 'package:payment_transaction/data/enums/payment_method.dart';

import 'package:payment/data/enums/payment_status.dart';

import 'package:order/data/enums/order_type.dart';

import 'package:order/data/enums/order_status.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:order/constants/order_di_keys.dart';
import 'package:order/applications/managers/order_form_manager.dart';

void registerOrderFormFieldsGetItDI() {
  // 🎯 Order Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.grandTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.deliveryNoteFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.deliveryPhoneFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.subTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.totalVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.deliveryChargeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.paidAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderDIKeys.dueAmountFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentMethod>>(
    () => EnumOptionCubit<PaymentMethod>(),
    instanceName: OrderDIKeys.paymentMethodFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<PaymentStatus>>(
    () => EnumOptionCubit<PaymentStatus>(),
    instanceName: OrderDIKeys.paymentStatusFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<OrderType>>(
    () => EnumOptionCubit<OrderType>(),
    instanceName: OrderDIKeys.orderTypeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<OrderStatus>>(
    () => EnumOptionCubit<OrderStatus>(),
    instanceName: OrderDIKeys.orderStatusFieldCubit,
  );

  // 🛠 Managers
  // 📋 Order Form Manager
  sl.registerLazySingleton<OrderFormManager>(
    () => OrderFormManager(
      grandTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.grandTotalFieldCubit),
      deliveryNoteFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.deliveryNoteFieldCubit),
      deliveryPhoneFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.deliveryPhoneFieldCubit),
      subTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.subTotalFieldCubit),
      totalDiscountFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.totalDiscountFieldCubit),
      totalVatFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.totalVatFieldCubit),
      deliveryChargeFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderDIKeys.deliveryChargeFieldCubit),
      paidAmountFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.paidAmountFieldCubit),
      dueAmountFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderDIKeys.dueAmountFieldCubit),
      paymentMethodFieldCubit: sl<EnumOptionCubit<PaymentMethod>>(
        instanceName: OrderDIKeys.paymentMethodFieldCubit,
      ),
      paymentStatusFieldCubit: sl<EnumOptionCubit<PaymentStatus>>(
        instanceName: OrderDIKeys.paymentStatusFieldCubit,
      ),
      orderTypeFieldCubit: sl<EnumOptionCubit<OrderType>>(
        instanceName: OrderDIKeys.orderTypeFieldCubit,
      ),
      orderStatusFieldCubit: sl<EnumOptionCubit<OrderStatus>>(
        instanceName: OrderDIKeys.orderStatusFieldCubit,
      ),
    ),
  );
}
