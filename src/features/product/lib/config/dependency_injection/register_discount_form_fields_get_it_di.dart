import 'package:product/data/enums/discount_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/discount_di_keys.dart';
import 'package:product/applications/managers/discount_form_manager.dart';

void registerDiscountFormFieldsGetItDI() {
  // 🎯 Discount Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DiscountDIKeys.discountAmountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DiscountDIKeys.discountedPriceFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: DiscountDIKeys.minUnitsFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<DiscountType>>(
    () => EnumOptionCubit<DiscountType>(),
    instanceName: DiscountDIKeys.discountTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Discount Form Manager
  sl.registerLazySingleton<DiscountFormManager>(
    () => DiscountFormManager(
      discountAmountFieldCubit: sl<TextFieldCubit>(
          instanceName: DiscountDIKeys.discountAmountFieldCubit),
      discountedPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: DiscountDIKeys.discountedPriceFieldCubit),
      minUnitsFieldCubit:
          sl<TextFieldCubit>(instanceName: DiscountDIKeys.minUnitsFieldCubit),
      discountTypeFieldCubit: sl<EnumOptionCubit<DiscountType>>(
        instanceName: DiscountDIKeys.discountTypeFieldCubit,
      ),
    ),
  );
}
