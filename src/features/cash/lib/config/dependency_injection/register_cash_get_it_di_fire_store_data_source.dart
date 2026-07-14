import 'package:cash/data/data_sources/fire_store_data_sources/cash_service_fire_store_data_source_impl.dart';
import 'package:cash/data/data_sources/fire_store_data_sources/i_data_sources/i_cash_service_fire_store_data_source.dart';
import 'package:cash/domain/repositories/cash_repository_fire_store_data_source_impl.dart';
import 'package:cash/domain/repositories/i_repositories/i_cash_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:cash/cash.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerCashGetItDIFireStoreDataSource() {
  /// ----------------- Cash Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ICashServiceFireStoreDataSource>(
      () => CashServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ICashRepository>(() =>
      CashRepositoryFireStoreDataSourceImpl(
          iCashServiceFireStoreDataSource: sl()));
}
