import 'package:subscription_plan/data/data_sources/fire_store_data_sources/subscription_plan_service_fire_store_data_source_impl.dart';
import 'package:subscription_plan/data/data_sources/fire_store_data_sources/i_data_sources/i_subscription_plan_service_fire_store_data_source.dart';
import 'package:subscription_plan/domain/repositories/subscription_plan_repository_fire_store_data_source_impl.dart';
import 'package:subscription_plan/domain/repositories/i_repositories/i_subscription_plan_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:subscription_plan/subscription_plan.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSubscriptionPlanGetItDIFireStoreDataSource() {
  /// ----------------- SubscriptionPlan Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISubscriptionPlanServiceFireStoreDataSource>(() =>
      SubscriptionPlanServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISubscriptionPlanRepository>(() =>
      SubscriptionPlanRepositoryFireStoreDataSourceImpl(
          iSubscriptionPlanServiceFireStoreDataSource: sl()));
}
