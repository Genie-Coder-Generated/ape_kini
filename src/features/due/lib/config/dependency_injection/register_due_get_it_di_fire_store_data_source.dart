import 'package:due/data/data_sources/fire_store_data_sources/due_service_fire_store_data_source_impl.dart';
import 'package:due/data/data_sources/fire_store_data_sources/i_data_sources/i_due_service_fire_store_data_source.dart';
import 'package:due/domain/repositories/due_repository_fire_store_data_source_impl.dart';
import 'package:due/domain/repositories/i_repositories/i_due_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:due/due.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:due/data/data_sources/fire_storage_data_sources/i_data_sources/i_due_image_service.dart';
import 'package:due/data/data_sources/fire_storage_data_sources/due_image_service_fire_storage_data_source_impl.dart';
import 'package:due/domain/repositories/i_repositories/i_due_image_repository.dart';
import 'package:due/domain/repositories/due_image_repository_fire_storage_data_source_impl.dart';
import 'package:due/domain/usecases/delete_due_image.dart';
import 'package:due/domain/usecases/upload_due_image.dart';

void registerDueGetItDIFireStoreDataSource() {
  /// ----------------- Due Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDueServiceFireStoreDataSource>(
      () => DueServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDueRepository>(() =>
      DueRepositoryFireStoreDataSourceImpl(
          iDueServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IDueImageService>(() =>
      DueImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IDueImageRepository>(
      () => DueImageRepositoryFireStorageDataSourceImpl(
            iDueImageService: sl(),
            iDueServiceFireStoreDataSource: sl(),
          ));
}
