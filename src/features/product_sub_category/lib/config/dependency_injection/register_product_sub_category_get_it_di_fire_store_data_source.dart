import 'package:product_sub_category/data/data_sources/fire_store_data_sources/product_sub_category_service_fire_store_data_source_impl.dart';
import 'package:product_sub_category/data/data_sources/fire_store_data_sources/i_data_sources/i_product_sub_category_service_fire_store_data_source.dart';
import 'package:product_sub_category/domain/repositories/product_sub_category_repository_fire_store_data_source_impl.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_sub_category/product_sub_category.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_sub_category_image_service.dart';
import 'package:product_sub_category/data/data_sources/fire_storage_data_sources/product_sub_category_image_service_fire_storage_data_source_impl.dart';
import 'package:product_sub_category/domain/repositories/i_repositories/i_product_sub_category_image_repository.dart';
import 'package:product_sub_category/domain/repositories/product_sub_category_image_repository_fire_storage_data_source_impl.dart';
import 'package:product_sub_category/domain/usecases/delete_product_sub_category_image.dart';
import 'package:product_sub_category/domain/usecases/upload_product_sub_category_image.dart';

void registerProductSubCategoryGetItDIFireStoreDataSource() {
  /// ----------------- ProductSubCategory Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IProductSubCategoryServiceFireStoreDataSource>(() =>
      ProductSubCategoryServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IProductSubCategoryRepository>(() =>
      ProductSubCategoryRepositoryFireStoreDataSourceImpl(
          iProductSubCategoryServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IProductSubCategoryImageService>(() =>
      ProductSubCategoryImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IProductSubCategoryImageRepository>(
      () => ProductSubCategoryImageRepositoryFireStorageDataSourceImpl(
            iProductSubCategoryImageService: sl(),
            iProductSubCategoryServiceFireStoreDataSource: sl(),
          ));
}
