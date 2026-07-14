import 'package:revenue/data/data_sources/fire_store_data_sources/revenue_service_fire_store_data_source_impl.dart';
import 'package:revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_revenue_service_fire_store_data_source.dart';
import 'package:revenue/domain/repositories/revenue_repository_fire_store_data_source_impl.dart';
import 'package:revenue/domain/repositories/i_repositories/i_revenue_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:revenue/revenue.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerRevenueGetItDIFireStoreDataSource() {
  /// ----------------- Revenue Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IRevenueServiceFireStoreDataSource>(() =>
      RevenueServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IRevenueRepository>(() =>
      RevenueRepositoryFireStoreDataSourceImpl(
          iRevenueServiceFireStoreDataSource: sl()));
}
