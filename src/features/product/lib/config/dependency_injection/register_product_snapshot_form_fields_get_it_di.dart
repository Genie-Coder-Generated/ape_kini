import 'package:product/data/enums/product_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/constants/product_snapshot_di_keys.dart';
import 'package:product/applications/managers/product_snapshot_form_manager.dart';

import 'package:shop_category/applications/managers/shop_category_form_manager.dart';

import 'package:product_category/applications/managers/product_category_form_manager.dart';

import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';

import 'package:unit/applications/managers/unit_form_manager.dart';

void registerProductSnapshotFormFieldsGetItDI() {
  // 🎯 ProductSnapshot Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ProductSnapshotDIKeys.productImageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductSnapshotDIKeys.productNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductSnapshotDIKeys.brandFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ProductSnapshotDIKeys.durationFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<ProductType>>(
    () => EnumOptionCubit<ProductType>(),
    instanceName: ProductSnapshotDIKeys.productTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 ProductSnapshot Form Manager
  sl.registerLazySingleton<ProductSnapshotFormManager>(
    () => ProductSnapshotFormManager(
      productImageFieldCubit: sl<ImageFieldCubit>(
          instanceName: ProductSnapshotDIKeys.productImageFieldCubit),
      productNameFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductSnapshotDIKeys.productNameFieldCubit),
      brandFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductSnapshotDIKeys.brandFieldCubit),
      durationFieldCubit: sl<TextFieldCubit>(
          instanceName: ProductSnapshotDIKeys.durationFieldCubit),
      shopCategoryFormManager: sl<ShopCategoryFormManager>(),
      productCategoryFormManager: sl<ProductCategoryFormManager>(),
      productSubCategoryFormManager: sl<ProductSubCategoryFormManager>(),
      durationUnitFormManager: sl<UnitFormManager>(),
      productTypeFieldCubit: sl<EnumOptionCubit<ProductType>>(
        instanceName: ProductSnapshotDIKeys.productTypeFieldCubit,
      ),
    ),
  );
}
