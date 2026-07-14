import 'package:delivery/data/data_sources/fire_store_data_sources/delivery_service_fire_store_data_source_impl.dart';
import 'package:delivery/data/data_sources/fire_store_data_sources/i_data_sources/i_delivery_service_fire_store_data_source.dart';
import 'package:delivery/domain/repositories/delivery_repository_fire_store_data_source_impl.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:delivery/delivery.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:delivery/data/data_sources/fire_storage_data_sources/i_data_sources/i_delivery_image_service.dart';
import 'package:delivery/data/data_sources/fire_storage_data_sources/delivery_image_service_fire_storage_data_source_impl.dart';
import 'package:delivery/domain/repositories/i_repositories/i_delivery_image_repository.dart';
import 'package:delivery/domain/repositories/delivery_image_repository_fire_storage_data_source_impl.dart';
import 'package:delivery/domain/usecases/delete_delivery_image.dart';
import 'package:delivery/domain/usecases/upload_delivery_image.dart';

void registerDeliveryGetItDIFireStoreDataSource() {
  /// ----------------- Delivery Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDeliveryServiceFireStoreDataSource>(() =>
      DeliveryServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDeliveryRepository>(() =>
      DeliveryRepositoryFireStoreDataSourceImpl(
          iDeliveryServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IDeliveryImageService>(() =>
      DeliveryImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IDeliveryImageRepository>(
      () => DeliveryImageRepositoryFireStorageDataSourceImpl(
            iDeliveryImageService: sl(),
            iDeliveryServiceFireStoreDataSource: sl(),
          ));
}
