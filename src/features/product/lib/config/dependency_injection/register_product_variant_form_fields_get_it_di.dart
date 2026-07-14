import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/product_variant_di_keys.dart';
import 'package:product/applications/managers/product_variant_form_manager.dart';

import 'package:product/applications/managers/stock_form_manager.dart';

void registerProductVariantFormFieldsGetItDI() {
  // 🎯 ProductVariant Form Field Cubits

  sl.registerFactory<List<ImageFieldCubit>>(
    () => <ImageFieldCubit>[],
    instanceName: ProductVariantDIKeys.imagesFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductVariantDIKeys.colorFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductVariantDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductVariantDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductVariantDIKeys.sizeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductVariantDIKeys.extraPriceFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ProductVariantDIKeys.isActiveSwitchCubit,
  );

  // 🛠 Managers
  // 📋 ProductVariant Form Manager
  sl.registerLazySingleton<ProductVariantFormManager>(
    () => ProductVariantFormManager(
      imagesFieldCubit: sl<List<ImageFieldCubit>>(
          instanceName: ProductVariantDIKeys.imagesFieldCubit),
      colorFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductVariantDIKeys.colorFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductVariantDIKeys.nameFieldCubit),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductVariantDIKeys.descriptionFieldCubit),
      sizeFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductVariantDIKeys.sizeFieldCubit),
      extraPriceFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductVariantDIKeys.extraPriceFieldCubit),
      isActiveSwitchCubit: sl<SwitchCubit>(
          instanceName: ProductVariantDIKeys.isActiveSwitchCubit),
      stockFormManager: sl<StockFormManager>(),
    ),
  );
}
