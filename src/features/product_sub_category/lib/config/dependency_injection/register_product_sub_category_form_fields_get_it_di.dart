import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_sub_category/constants/product_sub_category_di_keys.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';

void registerProductSubCategoryFormFieldsGetItDI() {
  // 🎯 ProductSubCategory Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ProductSubCategoryDIKeys.imageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductSubCategoryDIKeys.nameFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductSubCategory Form Manager
  sl.registerLazySingleton<ProductSubCategoryFormManager>(
    () => ProductSubCategoryFormManager(
      imageFieldCubit: sl<ImageFieldCubit>(
          instanceName: ProductSubCategoryDIKeys.imageFieldCubit),
      nameFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductSubCategoryDIKeys.nameFieldCubit),
    ),
  );
}
