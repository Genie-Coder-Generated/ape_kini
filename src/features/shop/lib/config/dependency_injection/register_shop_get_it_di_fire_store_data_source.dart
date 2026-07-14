import 'package:shop/data/data_sources/fire_store_data_sources/shop_service_fire_store_data_source_impl.dart';
import 'package:shop/data/data_sources/fire_store_data_sources/i_data_sources/i_shop_service_fire_store_data_source.dart';
import 'package:shop/domain/repositories/shop_repository_fire_store_data_source_impl.dart';
import 'package:shop/domain/repositories/i_repositories/i_shop_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/shop.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerShopGetItDIFireStoreDataSource() {
  /// ----------------- Shop Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IShopServiceFireStoreDataSource>(
      () => ShopServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IShopRepository>(() =>
      ShopRepositoryFireStoreDataSourceImpl(
          iShopServiceFireStoreDataSource: sl()));
}
