import 'package:inventory/data/data_sources/fire_store_data_sources/inventory_service_fire_store_data_source_impl.dart';
import 'package:inventory/data/data_sources/fire_store_data_sources/i_data_sources/i_inventory_service_fire_store_data_source.dart';
import 'package:inventory/domain/repositories/inventory_repository_fire_store_data_source_impl.dart';
import 'package:inventory/domain/repositories/i_repositories/i_inventory_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:inventory/inventory.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerInventoryGetItDIFireStoreDataSource() {
  /// ----------------- Inventory Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IInventoryServiceFireStoreDataSource>(() =>
      InventoryServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IInventoryRepository>(() =>
      InventoryRepositoryFireStoreDataSourceImpl(
          iInventoryServiceFireStoreDataSource: sl()));
}
