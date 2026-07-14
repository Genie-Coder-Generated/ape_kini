// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_shop_category_get_it_di.dart';
import 'register_shop_category_form_fields_get_it_di.dart';

import 'register_shop_category_get_it_di_fire_store_data_source.dart';

import 'package:shop_category/shop_category.dart';
import 'package:shop_category/constants/shop_category_di_keys.dart';

import 'package:shop_category/applications/data/builders/i_builder/i_shop_category_data_builder.dart';
import 'package:shop_category/applications/data/builders/shop_category_data_builder.dart';

import 'package:shop_category/applications/managers/shop_category_data_manager.dart';
import 'package:shop_category/applications/managers/shop_category_form_manager.dart';

import 'package:shop_category/domain/usecases/save_shop_category.dart';
import 'package:shop_category/domain/usecases/update_shop_category.dart';
import 'package:shop_category/domain/usecases/delete_shop_category.dart';

import 'package:shop_category/domain/usecases/get_all_shop_categories.dart';

import 'package:shop_category/view_models/shop_category_list_cubit/shop_category_list_cubit.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:shop_category/view_models/shop_category_delete_cubit/shop_category_delete_cubit.dart';

import 'package:shop_category/view_models/shop_category_search_cubit/shop_category_search_cubit.dart';

import 'package:shop_category/domain/usecases/upload_shop_category_image.dart';
import 'package:shop_category/domain/usecases/delete_shop_category_image.dart';
import 'package:shop_category/applications/managers/shop_category_image_manager.dart';
import 'package:shop_category/applications/managers/shop_category_image_state_manager.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_image_repository.dart';

import 'package:shop_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_category_image_service.dart';
import 'package:shop_category/data/data_sources/fire_storage_data_sources/shop_category_image_service_fire_storage_data_source_impl.dart';
import 'package:shop_category/domain/repositories/shop_category_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:shop_category/config/dependency_injection/register_shop_category_form_fields_get_it_di.dart';

void registerShopCategoryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ShopCategory Dependency Injection ----------------

  // 🗄 Data Sources

  registerShopCategoryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveShopCategory>(() => SaveShopCategory(sl()));
  sl.registerLazySingleton<UpdateShopCategory>(() => UpdateShopCategory(sl()));
  sl.registerLazySingleton<DeleteShopCategory>(() => DeleteShopCategory(sl()));

  sl.registerLazySingleton<GetAllShopCategories>(
      () => GetAllShopCategories(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadShopCategoryImage>(
      () => UploadShopCategoryImage(sl()));
  sl.registerLazySingleton<DeleteShopCategoryImage>(
      () => DeleteShopCategoryImage(sl()));

  // 🎯 Form Fields & Manager register
  registerShopCategoryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ShopCategoryDataManager>(
    () => ShopCategoryDataManager(
      saveShopCategory: sl<SaveShopCategory>(),
      updateShopCategory: sl<UpdateShopCategory>(),
      deleteShopCategory: sl<DeleteShopCategory>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ShopCategoryImageManager>(
    () => ShopCategoryImageManager(
      uploadShopCategoryImage: sl<UploadShopCategoryImage>(),
      deleteShopCategoryImage: sl<DeleteShopCategoryImage>(),
    ),
  );

  sl.registerFactory<ShopCategoryImageStateManager>(
    () => ShopCategoryImageStateManager(
      shopCategoryDataBuilder: sl<IShopCategoryDataBuilder>(),
      shopCategoryImageManager: sl<ShopCategoryImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IShopCategoryDataBuilder>(
      () => ShopCategoryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeShopCategoryGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<ShopCategoryListCubit>(() =>
      ShopCategoryListCubit(getAllShopCategories: sl<GetAllShopCategories>()));
  sl.registerFactory<ShopCategorySearchCubit>(() => ShopCategorySearchCubit(
      shopCategoryListCubit: sl<ShopCategoryListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ShopCategorySelectionCubit>(
      () => ShopCategorySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ShopCategoryDeleteCubit>(
    () => ShopCategoryDeleteCubit(
      shopCategoryFormManager: sl<ShopCategoryFormManager>(),
      shopCategoryDataBuilder: sl<IShopCategoryDataBuilder>(),
      shopCategoryDataManager: sl<ShopCategoryDataManager>(),
      shopCategoryImageStateManager: sl<ShopCategoryImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditShopCategoryCubit>(
    () => EditShopCategoryCubit(
      shopCategoryDataBuilder: sl<IShopCategoryDataBuilder>(),
      shopCategoryFormManager: sl<ShopCategoryFormManager>(),
      shopCategoryDataManager: sl<ShopCategoryDataManager>(),
      shopCategoryImageStateManager: sl<ShopCategoryImageStateManager>(),
    ),
  );
}
