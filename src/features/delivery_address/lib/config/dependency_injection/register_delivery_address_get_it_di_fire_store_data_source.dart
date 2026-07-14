import 'package:delivery_address/data/data_sources/fire_store_data_sources/delivery_address_service_fire_store_data_source_impl.dart';
import 'package:delivery_address/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_address_service_fire_store_data_source.dart';
import 'package:delivery_address/domain/repositories/delivery_address_repository_fire_store_data_source_impl.dart';
import 'package:delivery_address/domain/repositories/i_repositories/i_delivery_address_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery_address/delivery_address.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerDeliveryAddressGetItDIFireStoreDataSource() {
  /// ----------------- DeliveryAddress Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDeliveryAddressServiceFireStoreDataSource>(() =>
      DeliveryAddressServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDeliveryAddressRepository>(() =>
      DeliveryAddressRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iDeliveryAddressServiceFireStoreDataSource: sl()));
}
