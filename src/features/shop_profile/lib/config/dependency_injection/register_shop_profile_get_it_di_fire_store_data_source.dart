import 'package:shop_profile/data/data_sources/fire_store_data_sources/shop_profile_service_fire_store_data_source_impl.dart';
import 'package:shop_profile/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_profile_service_fire_store_data_source.dart';
import 'package:shop_profile/domain/repositories/shop_profile_repository_fire_store_data_source_impl.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop_profile/shop_profile.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:shop_profile/data/data_sources/fire_storage_data_sources/i_data_sources/i_shop_profile_image_service.dart';
import 'package:shop_profile/data/data_sources/fire_storage_data_sources/shop_profile_image_service_fire_storage_data_source_impl.dart';
import 'package:shop_profile/domain/repositories/i_repositories/i_shop_profile_image_repository.dart';
import 'package:shop_profile/domain/repositories/shop_profile_image_repository_fire_storage_data_source_impl.dart';
import 'package:shop_profile/domain/usecases/delete_shop_profile_image.dart';
import 'package:shop_profile/domain/usecases/upload_shop_profile_image.dart';

void registerShopProfileGetItDIFireStoreDataSource() {
  /// ----------------- ShopProfile Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IShopProfileServiceFireStoreDataSource>(() =>
      ShopProfileServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IShopProfileRepository>(() =>
      ShopProfileRepositoryFireStoreDataSourceImpl(
          iShopProfileServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IShopProfileImageService>(() =>
      ShopProfileImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IShopProfileImageRepository>(
      () => ShopProfileImageRepositoryFireStorageDataSourceImpl(
            iShopProfileImageService: sl(),
            iShopProfileServiceFireStoreDataSource: sl(),
          ));
}
