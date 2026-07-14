import 'package:measurement/data/data_sources/fire_store_data_sources/measurement_service_fire_store_data_source_impl.dart';
import 'package:measurement/data/data_sources/fire_store_data_sources/i_data_sources/i_measurement_service_fire_store_data_source.dart';
import 'package:measurement/domain/repositories/measurement_repository_fire_store_data_source_impl.dart';
import 'package:measurement/domain/repositories/i_repositories/i_measurement_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:measurement/measurement.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerMeasurementGetItDIFireStoreDataSource() {
  /// ----------------- Measurement Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IMeasurementServiceFireStoreDataSource>(() =>
      MeasurementServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IMeasurementRepository>(() =>
      MeasurementRepositoryFireStoreDataSourceImpl(
          iMeasurementServiceFireStoreDataSource: sl()));
}
