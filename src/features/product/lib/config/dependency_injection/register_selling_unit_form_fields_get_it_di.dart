import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/selling_unit_di_keys.dart';
import 'package:product/applications/managers/selling_unit_form_manager.dart';

import 'package:product/applications/managers/discount_form_manager.dart';

import 'package:product/applications/managers/product_offer_form_manager.dart';

void registerSellingUnitFormFieldsGetItDI() {
  // 🎯 SellingUnit Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: SellingUnitDIKeys.unitPriceFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: SellingUnitDIKeys.isDefaultSwitchCubit,
  );

  // 🛠 Managers
  // 📋 SellingUnit Form Manager
  sl.registerLazySingleton<SellingUnitFormManager>(
    () => SellingUnitFormManager(
      unitPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: SellingUnitDIKeys.unitPriceFieldCubit),
      discountFormManager: sl<DiscountFormManager>(),
      productOfferFormManager: sl<ProductOfferFormManager>(),
      isDefaultSwitchCubit:
          sl<SwitchCubit>(instanceName: SellingUnitDIKeys.isDefaultSwitchCubit),
    ),
  );
}
