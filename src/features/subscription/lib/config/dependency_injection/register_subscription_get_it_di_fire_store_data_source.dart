import 'package:subscription/data/data_sources/fire_store_data_sources/subscription_service_fire_store_data_source_impl.dart';
import 'package:subscription/data/data_sources/fire_store_data_sources/i_data_sources/i_subscription_service_fire_store_data_source.dart';
import 'package:subscription/domain/repositories/subscription_repository_fire_store_data_source_impl.dart';
import 'package:subscription/domain/repositories/i_repositories/i_subscription_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription/subscription.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSubscriptionGetItDIFireStoreDataSource() {
  /// ----------------- Subscription Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISubscriptionServiceFireStoreDataSource>(() =>
      SubscriptionServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISubscriptionRepository>(() =>
      SubscriptionRepositoryFireStoreDataSourceImpl(
          iSubscriptionServiceFireStoreDataSource: sl()));
}
