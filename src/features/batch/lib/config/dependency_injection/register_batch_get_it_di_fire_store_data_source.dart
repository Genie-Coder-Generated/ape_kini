import 'package:batch/data/data_sources/fire_store_data_sources/batch_service_fire_store_data_source_impl.dart';
import 'package:batch/data/data_sources/fire_store_data_sources/i_data_sources/i_batch_service_fire_store_data_source.dart';
import 'package:batch/domain/repositories/batch_repository_fire_store_data_source_impl.dart';
import 'package:batch/domain/repositories/i_repositories/i_batch_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch/batch.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerBatchGetItDIFireStoreDataSource() {
  /// ----------------- Batch Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IBatchServiceFireStoreDataSource>(
      () => BatchServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IBatchRepository>(() =>
      BatchRepositoryFireStoreDataSourceImpl(
          iBatchServiceFireStoreDataSource: sl()));
}
