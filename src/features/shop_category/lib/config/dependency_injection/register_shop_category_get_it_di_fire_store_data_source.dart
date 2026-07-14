import 'package:shop_category/data/data_sources/fire_store_data_sources/shop_category_service_fire_store_data_source_impl.dart';
import 'package:shop_category/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_category_service_fire_store_data_source.dart';
import 'package:shop_category/domain/repositories/shop_category_repository_fire_store_data_source_impl.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop_category/shop_category.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:shop_category/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_category_image_service.dart';
import 'package:shop_category/data/data_sources/fire_storage_data_sources/shop_category_image_service_fire_storage_data_source_impl.dart';
import 'package:shop_category/domain/repositories/i_repositories/i_shop_category_image_repository.dart';
import 'package:shop_category/domain/repositories/shop_category_image_repository_fire_storage_data_source_impl.dart';
import 'package:shop_category/domain/usecases/delete_shop_category_image.dart';
import 'package:shop_category/domain/usecases/upload_shop_category_image.dart';

void registerShopCategoryGetItDIFireStoreDataSource() {
  /// ----------------- ShopCategory Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IShopCategoryServiceFireStoreDataSource>(() =>
      ShopCategoryServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IShopCategoryRepository>(() =>
      ShopCategoryRepositoryFireStoreDataSourceImpl(
          iShopCategoryServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IShopCategoryImageService>(() =>
      ShopCategoryImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IShopCategoryImageRepository>(
      () => ShopCategoryImageRepositoryFireStorageDataSourceImpl(
            iShopCategoryImageService: sl(),
            iShopCategoryServiceFireStoreDataSource: sl(),
          ));
}
