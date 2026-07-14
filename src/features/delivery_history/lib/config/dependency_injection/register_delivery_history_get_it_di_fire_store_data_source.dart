import 'package:delivery_history/data/data_sources/fire_store_data_sources/delivery_history_service_fire_store_data_source_impl.dart';
import 'package:delivery_history/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_history_service_fire_store_data_source.dart';
import 'package:delivery_history/domain/repositories/delivery_history_repository_fire_store_data_source_impl.dart';
import 'package:delivery_history/domain/repositories/i_repositories/i_delivery_history_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_history/delivery_history.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerDeliveryHistoryGetItDIFireStoreDataSource() {
  /// ----------------- DeliveryHistory Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDeliveryHistoryServiceFireStoreDataSource>(() =>
      DeliveryHistoryServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDeliveryHistoryRepository>(() =>
      DeliveryHistoryRepositoryFireStoreDataSourceImpl(
          iDeliveryHistoryServiceFireStoreDataSource: sl()));
}
