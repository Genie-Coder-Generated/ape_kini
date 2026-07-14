import 'package:earning/data/data_sources/fire_store_data_sources/earning_service_fire_store_data_source_impl.dart';
import 'package:earning/data/data_sources/fire_store_data_sources/i_data_sources/i_earning_service_fire_store_data_source.dart';
import 'package:earning/domain/repositories/earning_repository_fire_store_data_source_impl.dart';
import 'package:earning/domain/repositories/i_repositories/i_earning_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:earning/earning.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerEarningGetItDIFireStoreDataSource() {
  /// ----------------- Earning Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IEarningServiceFireStoreDataSource>(() =>
      EarningServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IEarningRepository>(() =>
      EarningRepositoryFireStoreDataSourceImpl(
          iEarningServiceFireStoreDataSource: sl()));
}
