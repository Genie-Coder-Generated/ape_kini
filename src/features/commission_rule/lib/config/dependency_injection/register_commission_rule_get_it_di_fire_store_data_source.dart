import 'package:commission_rule/data/data_sources/fire_store_data_sources/commission_rule_service_fire_store_data_source_impl.dart';
import 'package:commission_rule/data/data_sources/fire_store_data_sources/i_data_sources/i_commission_rule_service_fire_store_data_source.dart';
import 'package:commission_rule/domain/repositories/commission_rule_repository_fire_store_data_source_impl.dart';
import 'package:commission_rule/domain/repositories/i_repositories/i_commission_rule_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:commission_rule/commission_rule.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerCommissionRuleGetItDIFireStoreDataSource() {
  /// ----------------- CommissionRule Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ICommissionRuleServiceFireStoreDataSource>(() =>
      CommissionRuleServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ICommissionRuleRepository>(() =>
      CommissionRuleRepositoryFireStoreDataSourceImpl(
          iCommissionRuleServiceFireStoreDataSource: sl()));
}
