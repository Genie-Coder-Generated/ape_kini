import 'package:cart/data/data_sources/fire_store_data_sources/cart_service_fire_store_data_source_impl.dart';
import 'package:cart/data/data_sources/fire_store_data_sources/i_data_sources/i_cart_service_fire_store_data_source.dart';
import 'package:cart/domain/repositories/cart_repository_fire_store_data_source_impl.dart';
import 'package:cart/domain/repositories/i_repositories/i_cart_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cart/cart.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerCartGetItDIFireStoreDataSource() {
  /// ----------------- Cart Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ICartServiceFireStoreDataSource>(
      () => CartServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ICartRepository>(() =>
      CartRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iCartServiceFireStoreDataSource: sl()));
}
