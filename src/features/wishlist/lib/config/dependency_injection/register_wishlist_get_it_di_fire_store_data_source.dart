import 'package:wishlist/data/data_sources/fire_store_data_sources/wishlist_service_fire_store_data_source_impl.dart';
import 'package:wishlist/data/data_sources/fire_store_data_sources/i_data_sources/i_wishlist_service_fire_store_data_source.dart';
import 'package:wishlist/domain/repositories/wishlist_repository_fire_store_data_source_impl.dart';
import 'package:wishlist/domain/repositories/i_repositories/i_wishlist_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:wishlist/wishlist.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerWishlistGetItDIFireStoreDataSource() {
  /// ----------------- Wishlist Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IWishlistServiceFireStoreDataSource>(() =>
      WishlistServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IWishlistRepository>(() =>
      WishlistRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iWishlistServiceFireStoreDataSource: sl()));
}
