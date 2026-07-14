import 'package:product_revenue/data/data_sources/fire_store_data_sources/product_revenue_service_fire_store_data_source_impl.dart';
import 'package:product_revenue/data/data_sources/fire_store_data_sources/i_data_sources/i_product_revenue_service_fire_store_data_source.dart';
import 'package:product_revenue/domain/repositories/product_revenue_repository_fire_store_data_source_impl.dart';
import 'package:product_revenue/domain/repositories/i_repositories/i_product_revenue_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:product_revenue/product_revenue.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerProductRevenueGetItDIFireStoreDataSource() {
  /// ----------------- ProductRevenue Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IProductRevenueServiceFireStoreDataSource>(() =>
      ProductRevenueServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IProductRevenueRepository>(() =>
      ProductRevenueRepositoryFireStoreDataSourceImpl(
          iProductRevenueServiceFireStoreDataSource: sl()));
}
