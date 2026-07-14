import 'package:cart_item/data/data_sources/fire_store_data_sources/cart_item_service_fire_store_data_source_impl.dart';
import 'package:cart_item/data/data_sources/fire_store_data_sources/i_data_sources/i_cart_item_service_fire_store_data_source.dart';
import 'package:cart_item/domain/repositories/cart_item_repository_fire_store_data_source_impl.dart';
import 'package:cart_item/domain/repositories/i_repositories/i_cart_item_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cart_item/cart_item.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerCartItemGetItDIFireStoreDataSource() {
  /// ----------------- CartItem Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ICartItemServiceFireStoreDataSource>(() =>
      CartItemServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ICartItemRepository>(() =>
      CartItemRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iCartItemServiceFireStoreDataSource: sl()));
}
