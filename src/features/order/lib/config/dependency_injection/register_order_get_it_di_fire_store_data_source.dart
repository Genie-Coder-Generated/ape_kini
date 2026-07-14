import 'package:order/data/data_sources/fire_store_data_sources/order_service_fire_store_data_source_impl.dart';
import 'package:order/data/data_sources/fire_store_data_sources/i_data_sources/i_order_service_fire_store_data_source.dart';
import 'package:order/domain/repositories/order_repository_fire_store_data_source_impl.dart';
import 'package:order/domain/repositories/i_repositories/i_order_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:order/order.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerOrderGetItDIFireStoreDataSource() {
  /// ----------------- Order Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IOrderServiceFireStoreDataSource>(
      () => OrderServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IOrderRepository>(() =>
      OrderRepositoryFireStoreDataSourceImpl(
          iOrderServiceFireStoreDataSource: sl()));
}
