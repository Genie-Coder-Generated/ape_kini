import 'package:refund_transaction/data/data_sources/fire_store_data_sources/refund_transaction_service_fire_store_data_source_impl.dart';
import 'package:refund_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_refund_transaction_service_fire_store_data_source.dart';
import 'package:refund_transaction/domain/repositories/refund_transaction_repository_fire_store_data_source_impl.dart';
import 'package:refund_transaction/domain/repositories/i_repositories/i_refund_transaction_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:refund_transaction/refund_transaction.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerRefundTransactionGetItDIFireStoreDataSource() {
  /// ----------------- RefundTransaction Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IRefundTransactionServiceFireStoreDataSource>(() =>
      RefundTransactionServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IRefundTransactionRepository>(() =>
      RefundTransactionRepositoryFireStoreDataSourceImpl(
          iRefundTransactionServiceFireStoreDataSource: sl()));
}
