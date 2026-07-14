import 'package:shop_category/data/enums/business_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop_category/constants/shop_category_di_keys.dart';
import 'package:shop_category/applications/managers/shop_category_form_manager.dart';

void registerShopCategoryFormFieldsGetItDI() {
  // 🎯 ShopCategory Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ShopCategoryDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopCategoryDIKeys.nameFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<BusinessType>>(
    () => EnumOptionCubit<BusinessType>(),
    instanceName: ShopCategoryDIKeys.businessTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 ShopCategory Form Manager
  sl.registerLazySingleton<ShopCategoryFormManager>(
    () => ShopCategoryFormManager(
      imgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: ShopCategoryDIKeys.imgUrlFieldCubit),
      nameFieldCubit:
          sl<TextFieldCubit>(instanceName: ShopCategoryDIKeys.nameFieldCubit),
      businessTypeFieldCubit: sl<EnumOptionCubit<BusinessType>>(
        instanceName: ShopCategoryDIKeys.businessTypeFieldCubit,
      ),
    ),
  );
}
