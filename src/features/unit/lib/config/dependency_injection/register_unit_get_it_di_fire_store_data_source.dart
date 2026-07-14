import 'package:unit/data/data_sources/fire_store_data_sources/unit_service_fire_store_data_source_impl.dart';
import 'package:unit/data/data_sources/fire_store_data_sources/i_data_sources/i_unit_service_fire_store_data_source.dart';
import 'package:unit/domain/repositories/unit_repository_fire_store_data_source_impl.dart';
import 'package:unit/domain/repositories/i_repositories/i_unit_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:unit/unit.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerUnitGetItDIFireStoreDataSource() {
  /// ----------------- Unit Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IUnitServiceFireStoreDataSource>(
      () => UnitServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IUnitRepository>(() =>
      UnitRepositoryFireStoreDataSourceImpl(
          iUnitServiceFireStoreDataSource: sl()));
}
