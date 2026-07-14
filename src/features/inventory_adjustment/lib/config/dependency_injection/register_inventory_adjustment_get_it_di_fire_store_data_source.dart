import 'package:inventory_adjustment/data/data_sources/fire_store_data_sources/inventory_adjustment_service_fire_store_data_source_impl.dart';
import 'package:inventory_adjustment/data/data_sources/fire_store_data_sources/i_data_sources/i_inventory_adjustment_service_fire_store_data_source.dart';
import 'package:inventory_adjustment/domain/repositories/inventory_adjustment_repository_fire_store_data_source_impl.dart';
import 'package:inventory_adjustment/domain/repositories/i_repositories/i_inventory_adjustment_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:inventory_adjustment/inventory_adjustment.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerInventoryAdjustmentGetItDIFireStoreDataSource() {
  /// ----------------- InventoryAdjustment Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IInventoryAdjustmentServiceFireStoreDataSource>(() =>
      InventoryAdjustmentServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IInventoryAdjustmentRepository>(() =>
      InventoryAdjustmentRepositoryFireStoreDataSourceImpl(
          iInventoryAdjustmentServiceFireStoreDataSource: sl()));
}
