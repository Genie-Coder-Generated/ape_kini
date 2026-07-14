import 'package:referral/data/data_sources/fire_store_data_sources/referral_service_fire_store_data_source_impl.dart';
import 'package:referral/data/data_sources/fire_store_data_sources/i_data_sources/i_referral_service_fire_store_data_source.dart';
import 'package:referral/domain/repositories/referral_repository_fire_store_data_source_impl.dart';
import 'package:referral/domain/repositories/i_repositories/i_referral_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:referral/referral.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerReferralGetItDIFireStoreDataSource() {
  /// ----------------- Referral Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IReferralServiceFireStoreDataSource>(() =>
      ReferralServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IReferralRepository>(() =>
      ReferralRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iReferralServiceFireStoreDataSource: sl()));
}
