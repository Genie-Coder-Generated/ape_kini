import 'package:payment/data/data_sources/fire_store_data_sources/payment_service_fire_store_data_source_impl.dart';
import 'package:payment/data/data_sources/fire_store_data_sources/i_data_sources/i_payment_service_fire_store_data_source.dart';
import 'package:payment/domain/repositories/payment_repository_fire_store_data_source_impl.dart';
import 'package:payment/domain/repositories/i_repositories/i_payment_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:payment/payment.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerPaymentGetItDIFireStoreDataSource() {
  /// ----------------- Payment Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IPaymentServiceFireStoreDataSource>(() =>
      PaymentServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IPaymentRepository>(() =>
      PaymentRepositoryFireStoreDataSourceImpl(
          iPaymentServiceFireStoreDataSource: sl()));
}
