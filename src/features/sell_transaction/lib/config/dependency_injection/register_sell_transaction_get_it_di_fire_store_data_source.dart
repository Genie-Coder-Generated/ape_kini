import 'package:sell_transaction/data/data_sources/fire_store_data_sources/sell_transaction_service_fire_store_data_source_impl.dart';
import 'package:sell_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_sell_transaction_service_fire_store_data_source.dart';
import 'package:sell_transaction/domain/repositories/sell_transaction_repository_fire_store_data_source_impl.dart';
import 'package:sell_transaction/domain/repositories/i_repositories/i_sell_transaction_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:sell_transaction/sell_transaction.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSellTransactionGetItDIFireStoreDataSource() {
  /// ----------------- SellTransaction Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISellTransactionServiceFireStoreDataSource>(() =>
      SellTransactionServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISellTransactionRepository>(() =>
      SellTransactionRepositoryFireStoreDataSourceImpl(
          iSellTransactionServiceFireStoreDataSource: sl()));
}
