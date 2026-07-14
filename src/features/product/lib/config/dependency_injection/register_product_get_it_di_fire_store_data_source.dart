import 'package:product/data/data_sources/fire_store_data_sources/product_service_fire_store_data_source_impl.dart';
import 'package:product/data/data_sources/fire_store_data_sources/i_data_sources/i_product_service_fire_store_data_source.dart';
import 'package:product/domain/repositories/product_repository_fire_store_data_source_impl.dart';
import 'package:product/domain/repositories/i_repositories/i_product_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product/product.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:product/data/data_sources/fire_storage_data_sources/i_data_sources/i_product_image_service.dart';
import 'package:product/data/data_sources/fire_storage_data_sources/product_image_service_fire_storage_data_source_impl.dart';
import 'package:product/domain/repositories/i_repositories/i_product_image_repository.dart';
import 'package:product/domain/repositories/product_image_repository_fire_storage_data_source_impl.dart';
import 'package:product/domain/usecases/delete_product_image.dart';
import 'package:product/domain/usecases/upload_product_image.dart';

void registerProductGetItDIFireStoreDataSource() {
  /// ----------------- Product Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IProductServiceFireStoreDataSource>(() =>
      ProductServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IProductRepository>(() =>
      ProductRepositoryFireStoreDataSourceImpl(
          iProductServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IProductImageService>(() =>
      ProductImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IProductImageRepository>(
      () => ProductImageRepositoryFireStorageDataSourceImpl(
            iProductImageService: sl(),
            iProductServiceFireStoreDataSource: sl(),
          ));
}
