import 'package:order_item/data/data_sources/fire_store_data_sources/order_item_service_fire_store_data_source_impl.dart';
import 'package:order_item/data/data_sources/fire_store_data_sources/i_data_sources/i_order_item_service_fire_store_data_source.dart';
import 'package:order_item/domain/repositories/order_item_repository_fire_store_data_source_impl.dart';
import 'package:order_item/domain/repositories/i_repositories/i_order_item_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:order_item/order_item.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerOrderItemGetItDIFireStoreDataSource() {
  /// ----------------- OrderItem Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IOrderItemServiceFireStoreDataSource>(() =>
      OrderItemServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IOrderItemRepository>(() =>
      OrderItemRepositoryFireStoreDataSourceImpl(
          iOrderItemServiceFireStoreDataSource: sl()));
}
