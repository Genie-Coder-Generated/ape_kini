import 'package:withdrawal_request/data/data_sources/fire_store_data_sources/withdrawal_request_service_fire_store_data_source_impl.dart';
import 'package:withdrawal_request/data/data_sources/fire_store_data_sources/i_data_sources/i_withdrawal_request_service_fire_store_data_source.dart';
import 'package:withdrawal_request/domain/repositories/withdrawal_request_repository_fire_store_data_source_impl.dart';
import 'package:withdrawal_request/domain/repositories/i_repositories/i_withdrawal_request_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:withdrawal_request/withdrawal_request.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerWithdrawalRequestGetItDIFireStoreDataSource() {
  /// ----------------- WithdrawalRequest Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IWithdrawalRequestServiceFireStoreDataSource>(() =>
      WithdrawalRequestServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IWithdrawalRequestRepository>(() =>
      WithdrawalRequestRepositoryFireStoreDataSourceImpl(
          iWithdrawalRequestServiceFireStoreDataSource: sl()));
}
