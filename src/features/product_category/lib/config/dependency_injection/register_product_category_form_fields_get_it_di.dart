import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_category/constants/product_category_di_keys.dart';
import 'package:product_category/applications/managers/product_category_form_manager.dart';

void registerProductCategoryFormFieldsGetItDI() {
  // 🎯 ProductCategory Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ProductCategoryDIKeys.imageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductCategoryDIKeys.nameFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductCategory Form Manager
  sl.registerLazySingleton<ProductCategoryFormManager>(
    () => ProductCategoryFormManager(
      imageFieldCubit: sl<ImageFieldCubit>(
          instanceName: ProductCategoryDIKeys.imageFieldCubit),
      nameFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductCategoryDIKeys.nameFieldCubit),
    ),
  );
}
