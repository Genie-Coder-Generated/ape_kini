import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/product_offer_di_keys.dart';
import 'package:product/applications/managers/product_offer_form_manager.dart';

void registerProductOfferFormFieldsGetItDI() {
  // 🎯 ProductOffer Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.minUnitsToBuyFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.freeUnitsFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ProductOfferDIKeys.startDateFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: ProductOfferDIKeys.endDateFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.productIdFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.productNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.productImageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.titleFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductOfferDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductOffer Form Manager
  sl.registerLazySingleton<ProductOfferFormManager>(
    () => ProductOfferFormManager(
      minUnitsToBuyFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.minUnitsToBuyFieldCubit),
      freeUnitsFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.freeUnitsFieldCubit),
      startDateFieldCubit: sl<DateTimeCubit>(
          instanceName: ProductOfferDIKeys.startDateFieldCubit),
      endDateFieldCubit:
          sl<DateTimeCubit>(instanceName: ProductOfferDIKeys.endDateFieldCubit),
      productIdFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.productIdFieldCubit),
      productNameFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.productNameFieldCubit),
      productImageFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.productImageFieldCubit),
      titleFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductOfferDIKeys.titleFieldCubit),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductOfferDIKeys.descriptionFieldCubit),
    ),
  );
}
