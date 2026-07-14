// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_product_category_get_it_di.dart';
import 'register_product_category_form_fields_get_it_di.dart';

import 'register_product_category_get_it_di_fire_store_data_source.dart';

import 'package:product_category/product_category.dart';
import 'package:product_category/constants/product_category_di_keys.dart';

import 'package:product_category/applications/data/builders/i_builder/i_product_category_data_builder.dart';
import 'package:product_category/applications/data/builders/product_category_data_builder.dart';

import 'package:product_category/applications/managers/product_category_data_manager.dart';
import 'package:product_category/applications/managers/product_category_form_manager.dart';

import 'package:product_category/domain/usecases/save_product_category.dart';
import 'package:product_category/domain/usecases/update_product_category.dart';
import 'package:product_category/domain/usecases/delete_product_category.dart';

import 'package:product_category/domain/usecases/get_stream_all_product_categories.dart';

import 'package:product_category/view_models/product_category_list_cubit/product_category_list_cubit.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:product_category/view_models/product_category_delete_cubit/product_category_delete_cubit.dart';

import 'package:product_category/domain/usecases/upload_product_category_image.dart';
import 'package:product_category/domain/usecases/delete_product_category_image.dart';
import 'package:product_category/applications/managers/product_category_image_manager.dart';
import 'package:product_category/applications/managers/product_category_image_state_manager.dart';
import 'package:product_category/domain/repositories/i_repositories/i_product_category_image_repository.dart';

import 'package:product_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_category_image_service.dart';
import 'package:product_category/data/data_sources/fire_storage_data_sources/product_category_image_service_fire_storage_data_source_impl.dart';
import 'package:product_category/domain/repositories/product_category_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:product_category/config/dependency_injection/register_product_category_form_fields_get_it_di.dart';

void registerProductCategoryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ProductCategory Dependency Injection ----------------

  // 🗄 Data Sources

  registerProductCategoryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveProductCategory>(
      () => SaveProductCategory(sl()));
  sl.registerLazySingleton<UpdateProductCategory>(
      () => UpdateProductCategory(sl()));
  sl.registerLazySingleton<DeleteProductCategory>(
      () => DeleteProductCategory(sl()));

  sl.registerLazySingleton<GetStreamAllProductCategories>(
      () => GetStreamAllProductCategories(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadProductCategoryImage>(
      () => UploadProductCategoryImage(sl()));
  sl.registerLazySingleton<DeleteProductCategoryImage>(
      () => DeleteProductCategoryImage(sl()));

  // 🎯 Form Fields & Manager register
  registerProductCategoryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ProductCategoryDataManager>(
    () => ProductCategoryDataManager(
      saveProductCategory: sl<SaveProductCategory>(),
      updateProductCategory: sl<UpdateProductCategory>(),
      deleteProductCategory: sl<DeleteProductCategory>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ProductCategoryImageManager>(
    () => ProductCategoryImageManager(
      uploadProductCategoryImage: sl<UploadProductCategoryImage>(),
      deleteProductCategoryImage: sl<DeleteProductCategoryImage>(),
    ),
  );

  sl.registerFactory<ProductCategoryImageStateManager>(
    () => ProductCategoryImageStateManager(
      productCategoryDataBuilder: sl<IProductCategoryDataBuilder>(),
      productCategoryImageManager: sl<ProductCategoryImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IProductCategoryDataBuilder>(
      () => ProductCategoryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeProductCategoryGetItDI();

  // 📡 View Models

  sl.registerFactory<ProductCategoryListCubit>(() => ProductCategoryListCubit(
      shopCategorySelectionCubit: sl(),
      getStreamAllProductCategories: sl<GetStreamAllProductCategories>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ProductCategorySelectionCubit>(
      () => ProductCategorySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ProductCategoryDeleteCubit>(
    () => ProductCategoryDeleteCubit(
      productCategoryFormManager: sl<ProductCategoryFormManager>(),
      productCategoryDataBuilder: sl<IProductCategoryDataBuilder>(),
      productCategoryDataManager: sl<ProductCategoryDataManager>(),
      productCategoryImageStateManager: sl<ProductCategoryImageStateManager>(),
      shopCategorySelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditProductCategoryCubit>(
    () => EditProductCategoryCubit(
      productCategoryDataBuilder: sl<IProductCategoryDataBuilder>(),
      productCategoryFormManager: sl<ProductCategoryFormManager>(),
      productCategoryDataManager: sl<ProductCategoryDataManager>(),
      productCategoryImageStateManager: sl<ProductCategoryImageStateManager>(),
      shopCategorySelectionCubit: sl(),
    ),
  );
}
