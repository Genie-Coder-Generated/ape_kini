import 'package:selling_unit_revenue/data/data_sources/fire_store_data_sources/selling_unit_revenue_service_fire_store_data_source_impl.dart';
import 'package:selling_unit_revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_selling_unit_revenue_service_fire_store_data_source.dart';
import 'package:selling_unit_revenue/domain/repositories/selling_unit_revenue_repository_fire_store_data_source_impl.dart';
import 'package:selling_unit_revenue/domain/repositories/i_repositories/i_selling_unit_revenue_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:selling_unit_revenue/selling_unit_revenue.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSellingUnitRevenueGetItDIFireStoreDataSource() {
  /// ----------------- SellingUnitRevenue Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISellingUnitRevenueServiceFireStoreDataSource>(() =>
      SellingUnitRevenueServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISellingUnitRevenueRepository>(() =>
      SellingUnitRevenueRepositoryFireStoreDataSourceImpl(
          iSellingUnitRevenueServiceFireStoreDataSource: sl()));
}
