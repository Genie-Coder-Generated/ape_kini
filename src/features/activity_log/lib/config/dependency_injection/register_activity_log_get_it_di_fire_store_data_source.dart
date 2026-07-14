import 'package:activity_log/data/data_sources/fire_store_data_sources/activity_log_service_fire_store_data_source_impl.dart';
import 'package:activity_log/data/data_sources/fire_store_data_sources/i_data_sources/i_activity_log_service_fire_store_data_source.dart';
import 'package:activity_log/domain/repositories/activity_log_repository_fire_store_data_source_impl.dart';
import 'package:activity_log/domain/repositories/i_repositories/i_activity_log_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:activity_log/activity_log.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerActivityLogGetItDIFireStoreDataSource() {
  /// ----------------- ActivityLog Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IActivityLogServiceFireStoreDataSource>(() =>
      ActivityLogServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IActivityLogRepository>(() =>
      ActivityLogRepositoryFireStoreDataSourceImpl(
          iActivityLogServiceFireStoreDataSource: sl()));
}
