import 'package:shift/data/data_sources/fire_store_data_sources/shift_service_fire_store_data_source_impl.dart';
import 'package:shift/data/data_sources/fire_store_data_sources/i_data_sources/i_shift_service_fire_store_data_source.dart';
import 'package:shift/domain/repositories/shift_repository_fire_store_data_source_impl.dart';
import 'package:shift/domain/repositories/i_repositories/i_shift_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shift/shift.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerShiftGetItDIFireStoreDataSource() {
  /// ----------------- Shift Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IShiftServiceFireStoreDataSource>(
      () => ShiftServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IShiftRepository>(() =>
      ShiftRepositoryFireStoreDataSourceImpl(
          iShiftServiceFireStoreDataSource: sl()));
}
