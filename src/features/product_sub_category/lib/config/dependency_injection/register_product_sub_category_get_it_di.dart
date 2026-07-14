// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_product_sub_category_get_it_di.dart';
import 'register_product_sub_category_form_fields_get_it_di.dart';

import 'register_product_sub_category_get_it_di_fire_store_data_source.dart';

import 'package:product_sub_category/product_sub_category.dart';
import 'package:product_sub_category/constants/product_sub_category_di_keys.dart';

import 'package:product_sub_category/applications/data/builders/i_builder/i_product_sub_category_data_builder.dart';
import 'package:product_sub_category/applications/data/builders/product_sub_category_data_builder.dart';

import 'package:product_sub_category/applications/managers/product_sub_category_data_manager.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_form_manager.dart';

import 'package:product_sub_category/domain/usecases/save_product_sub_category.dart';
import 'package:product_sub_category/domain/usecases/update_product_sub_category.dart';
import 'package:product_sub_category/domain/usecases/delete_product_sub_category.dart';

import 'package:product_sub_category/domain/usecases/get_stream_all_product_sub_categories.dart';

import 'package:product_sub_category/view_models/product_sub_category_list_cubit/product_sub_category_list_cubit.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:product_sub_category/view_models/product_sub_category_delete_cubit/product_sub_category_delete_cubit.dart';

import 'package:product_sub_category/domain/usecases/upload_product_sub_category_image.dart';
import 'package:product_sub_category/domain/usecases/delete_product_sub_category_image.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_image_manager.dart';
import 'package:product_sub_category/applications/managers/product_sub_category_image_state_manager.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_image_repository.dart';

import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_sub_category_image_service.dart';
import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/product_sub_category_image_service_fire_storage_data_source_impl.dart';
import 'package:product_sub_category/domain/repositories/product_sub_category_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:product_sub_category/config/dependency_injection/register_product_sub_category_form_fields_get_it_di.dart';

void registerProductSubCategoryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ProductSubCategory Dependency Injection ----------------

  // 🗄 Data Sources

  registerProductSubCategoryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveProductSubCategory>(
      () => SaveProductSubCategory(sl()));
  sl.registerLazySingleton<UpdateProductSubCategory>(
      () => UpdateProductSubCategory(sl()));
  sl.registerLazySingleton<DeleteProductSubCategory>(
      () => DeleteProductSubCategory(sl()));

  sl.registerLazySingleton<GetStreamAllProductSubCategories>(
      () => GetStreamAllProductSubCategories(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadProductSubCategoryImage>(
      () => UploadProductSubCategoryImage(sl()));
  sl.registerLazySingleton<DeleteProductSubCategoryImage>(
      () => DeleteProductSubCategoryImage(sl()));

  // 🎯 Form Fields & Manager register
  registerProductSubCategoryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ProductSubCategoryDataManager>(
    () => ProductSubCategoryDataManager(
      saveProductSubCategory: sl<SaveProductSubCategory>(),
      updateProductSubCategory: sl<UpdateProductSubCategory>(),
      deleteProductSubCategory: sl<DeleteProductSubCategory>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ProductSubCategoryImageManager>(
    () => ProductSubCategoryImageManager(
      uploadProductSubCategoryImage: sl<UploadProductSubCategoryImage>(),
      deleteProductSubCategoryImage: sl<DeleteProductSubCategoryImage>(),
    ),
  );

  sl.registerFactory<ProductSubCategoryImageStateManager>(
    () => ProductSubCategoryImageStateManager(
      productSubCategoryDataBuilder: sl<IProductSubCategoryDataBuilder>(),
      productSubCategoryImageManager: sl<ProductSubCategoryImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IProductSubCategoryDataBuilder>(
      () => ProductSubCategoryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeProductSubCategoryGetItDI();

  // 📡 View Models

  sl.registerFactory<ProductSubCategoryListCubit>(() =>
      ProductSubCategoryListCubit(
          shopCategorySelectionCubit: sl(),
          productCategorySelectionCubit: sl(),
          getStreamAllProductSubCategories:
              sl<GetStreamAllProductSubCategories>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ProductSubCategorySelectionCubit>(
      () => ProductSubCategorySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ProductSubCategoryDeleteCubit>(
    () => ProductSubCategoryDeleteCubit(
      productSubCategoryFormManager: sl<ProductSubCategoryFormManager>(),
      productSubCategoryDataBuilder: sl<IProductSubCategoryDataBuilder>(),
      productSubCategoryDataManager: sl<ProductSubCategoryDataManager>(),
      productSubCategoryImageStateManager:
          sl<ProductSubCategoryImageStateManager>(),
      shopCategorySelectionCubit: sl(),
      productCategorySelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditProductSubCategoryCubit>(
    () => EditProductSubCategoryCubit(
      productSubCategoryDataBuilder: sl<IProductSubCategoryDataBuilder>(),
      productSubCategoryFormManager: sl<ProductSubCategoryFormManager>(),
      productSubCategoryDataManager: sl<ProductSubCategoryDataManager>(),
      productSubCategoryImageStateManager:
          sl<ProductSubCategoryImageStateManager>(),
      shopCategorySelectionCubit: sl(),
      productCategorySelectionCubit: sl(),
    ),
  );
}
