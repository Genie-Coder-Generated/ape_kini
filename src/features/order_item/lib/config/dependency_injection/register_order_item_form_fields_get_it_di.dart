import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:order_item/constants/order_item_di_keys.dart';
import 'package:order_item/applications/managers/order_item_form_manager.dart';

void registerOrderItemFormFieldsGetItDI() {
  // 🎯 OrderItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.grandTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.deliveredQuantityGrandTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.orderedQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.deliveredQuantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.totalPriceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: OrderItemDIKeys.totalVatFieldCubit,
  );

  // 🛠 Managers
  // 📋 OrderItem Form Manager
  sl.registerLazySingleton<OrderItemFormManager>(
    () => OrderItemFormManager(
      grandTotalFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.grandTotalFieldCubit),
      deliveredQuantityGrandTotalFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.deliveredQuantityGrandTotalFieldCubit),
      orderedQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.orderedQuantityFieldCubit),
      deliveredQuantityFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.deliveredQuantityFieldCubit),
      totalPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.totalPriceFieldCubit),
      totalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: OrderItemDIKeys.totalDiscountFieldCubit),
      totalVatFieldCubit:
          sl<TextFieldCubit>(instanceName: OrderItemDIKeys.totalVatFieldCubit),
    ),
  );
}
