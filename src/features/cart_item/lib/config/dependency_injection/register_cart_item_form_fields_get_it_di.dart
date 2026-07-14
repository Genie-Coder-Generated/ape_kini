import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cart_item/constants/cart_item_di_keys.dart';
import 'package:cart_item/applications/managers/cart_item_form_manager.dart';

import 'package:product/applications/managers/selling_unit_form_manager.dart';

void registerCartItemFormFieldsGetItDI() {
  // 🎯 CartItem Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.quantityFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.totalWeightFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.subTotalFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.totalDiscountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.totalVatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: CartItemDIKeys.grandTotalFieldCubit,
  );

  // 🛠 Managers
  // 📋 CartItem Form Manager
  sl.registerLazySingleton<CartItemFormManager>(
    () => CartItemFormManager(
      quantityFieldCubit:
          sl<TextFieldCubit>(instanceName: CartItemDIKeys.quantityFieldCubit),
      totalWeightFieldCubit: sl<TextFieldCubit>(
          instanceName: CartItemDIKeys.totalWeightFieldCubit),
      subTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartItemDIKeys.subTotalFieldCubit),
      totalDiscountFieldCubit: sl<TextFieldCubit>(
          instanceName: CartItemDIKeys.totalDiscountFieldCubit),
      totalVatFieldCubit:
          sl<TextFieldCubit>(instanceName: CartItemDIKeys.totalVatFieldCubit),
      grandTotalFieldCubit:
          sl<TextFieldCubit>(instanceName: CartItemDIKeys.grandTotalFieldCubit),
      selectedUnitFormManager: sl<SellingUnitFormManager>(),
    ),
  );
}
