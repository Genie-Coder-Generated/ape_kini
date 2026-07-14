import 'package:rider/data/data_sources/fire_store_data_sources/rider_service_fire_store_data_source_impl.dart';
import 'package:rider/data/data_sources/fire_store_data_sources/i_data_sources/i_rider_service_fire_store_data_source.dart';
import 'package:rider/domain/repositories/rider_repository_fire_store_data_source_impl.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:rider/rider.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:rider/data/data_sources/fire_storage_data_sources/i_data_sources/i_rider_image_service.dart';
import 'package:rider/data/data_sources/fire_storage_data_sources/rider_image_service_fire_storage_data_source_impl.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_image_repository.dart';
import 'package:rider/domain/repositories/rider_image_repository_fire_storage_data_source_impl.dart';
import 'package:rider/domain/usecases/delete_rider_image.dart';
import 'package:rider/domain/usecases/upload_rider_image.dart';

void registerRiderGetItDIFireStoreDataSource() {
  /// ----------------- Rider Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IRiderServiceFireStoreDataSource>(
      () => RiderServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IRiderRepository>(() =>
      RiderRepositoryFireStoreDataSourceImpl(
          iRiderServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IRiderImageService>(() =>
      RiderImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IRiderImageRepository>(
      () => RiderImageRepositoryFireStorageDataSourceImpl(
            iRiderImageService: sl(),
            iRiderServiceFireStoreDataSource: sl(),
          ));
}
