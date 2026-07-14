import 'package:payment_ref/data/data_sources/fire_store_data_sources/payment_ref_service_fire_store_data_source_impl.dart';
import 'package:payment_ref/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_ref_service_fire_store_data_source.dart';
import 'package:payment_ref/domain/repositories/payment_ref_repository_fire_store_data_source_impl.dart';
import 'package:payment_ref/domain/repositories/i_repositories/i_payment_ref_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment_ref/payment_ref.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerPaymentRefGetItDIFireStoreDataSource() {
  /// ----------------- PaymentRef Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IPaymentRefServiceFireStoreDataSource>(() =>
      PaymentRefServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IPaymentRefRepository>(() =>
      PaymentRefRepositoryFireStoreDataSourceImpl(
          iPaymentRefServiceFireStoreDataSource: sl()));
}
