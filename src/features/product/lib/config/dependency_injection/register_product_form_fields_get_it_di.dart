import 'package:product/data/enums/product_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/product_di_keys.dart';
import 'package:product/applications/managers/product_form_manager.dart';

void registerProductFormFieldsGetItDI() {
  // 🎯 Product Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ProductDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.barCodeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.brandFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.vatFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.durationFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.ratingCountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ProductDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ProductDIKeys.isFeaturedSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<ProductType>>(
    () => EnumOptionCubit<ProductType>(),
    instanceName: ProductDIKeys.productTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 Product Form Manager
  sl.registerLazySingleton<ProductFormManager>(
    () => ProductFormManager(
      imgUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: ProductDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.nameFieldCubit),
      barCodeFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.barCodeFieldCubit),
      brandFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.brandFieldCubit),
      vatFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.vatFieldCubit),
      durationFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.durationFieldCubit),
      ratingCountFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.ratingCountFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.ratingFieldCubit),
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: ProductDIKeys.isActiveSwitchCubit),
      isFeaturedSwitchCubit:
          sl<SwitchCubit>(instanceName: ProductDIKeys.isFeaturedSwitchCubit),
      productTypeFieldCubit: sl<EnumOptionCubit<ProductType>>(
        instanceName: ProductDIKeys.productTypeFieldCubit,
      ),
      descriptionFieldCubit:
          sl<TextFieldCubit>(instanceName: ProductDIKeys.descriptionFieldCubit),
    ),
  );
}
