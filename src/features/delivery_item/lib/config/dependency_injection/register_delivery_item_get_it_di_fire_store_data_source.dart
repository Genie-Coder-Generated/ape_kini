import 'package:delivery_item/data/data_sources/fire_store_data_sources/delivery_item_service_fire_store_data_source_impl.dart';
import 'package:delivery_item/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_item_service_fire_store_data_source.dart';
import 'package:delivery_item/domain/repositories/delivery_item_repository_fire_store_data_source_impl.dart';
import 'package:delivery_item/domain/repositories/i_repositories/i_delivery_item_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_item/delivery_item.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerDeliveryItemGetItDIFireStoreDataSource() {
  /// ----------------- DeliveryItem Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDeliveryItemServiceFireStoreDataSource>(() =>
      DeliveryItemServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDeliveryItemRepository>(() =>
      DeliveryItemRepositoryFireStoreDataSourceImpl(
          iDeliveryItemServiceFireStoreDataSource: sl()));
}
