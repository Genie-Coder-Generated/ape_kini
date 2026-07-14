import 'package:payment_transaction/data/data_sources/fire_store_data_sources/payment_transaction_service_fire_store_data_source_impl.dart';
import 'package:payment_transaction/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_transaction_service_fire_store_data_source.dart';
import 'package:payment_transaction/domain/repositories/payment_transaction_repository_fire_store_data_source_impl.dart';
import 'package:payment_transaction/domain/repositories/i_repositories/i_payment_transaction_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment_transaction/payment_transaction.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerPaymentTransactionGetItDIFireStoreDataSource() {
  /// ----------------- PaymentTransaction Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IPaymentTransactionServiceFireStoreDataSource>(() =>
      PaymentTransactionServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IPaymentTransactionRepository>(() =>
      PaymentTransactionRepositoryFireStoreDataSourceImpl(
          iPaymentTransactionServiceFireStoreDataSource: sl()));
}
