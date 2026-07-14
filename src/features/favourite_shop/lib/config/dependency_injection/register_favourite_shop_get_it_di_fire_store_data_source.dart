import 'package:favourite_shop/data/data_sources/fire_store_data_sources/favourite_shop_service_fire_store_data_source_impl.dart';
import 'package:favourite_shop/data/data_sources/fire_store_data_sources/i_data_sources/i_favourite_shop_service_fire_store_data_source.dart';
import 'package:favourite_shop/domain/repositories/favourite_shop_repository_fire_store_data_source_impl.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:favourite_shop/favourite_shop.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/i_data_sources/i_favourite_shop_image_service.dart';
import 'package:favourite_shop/data/data_sources/fire_storage_data_sources/favourite_shop_image_service_fire_storage_data_source_impl.dart';
import 'package:favourite_shop/domain/repositories/i_repositories/i_favourite_shop_image_repository.dart';
import 'package:favourite_shop/domain/repositories/favourite_shop_image_repository_fire_storage_data_source_impl.dart';
import 'package:favourite_shop/domain/usecases/delete_favourite_shop_image.dart';
import 'package:favourite_shop/domain/usecases/upload_favourite_shop_image.dart';

void registerFavouriteShopGetItDIFireStoreDataSource() {
  /// ----------------- FavouriteShop Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IFavouriteShopServiceFireStoreDataSource>(() =>
      FavouriteShopServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IFavouriteShopRepository>(() =>
      FavouriteShopRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iFavouriteShopServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IFavouriteShopImageService>(() =>
      FavouriteShopImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IFavouriteShopImageRepository>(
      () => FavouriteShopImageRepositoryFireStorageDataSourceImpl(
            iAuthStateServiceFirebaseAuthDataSource: sl(),
            iFavouriteShopImageService: sl(),
            iFavouriteShopServiceFireStoreDataSource: sl(),
          ));
}
