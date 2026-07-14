import 'package:notification/data/data_sources/fire_store_data_sources/notification_service_fire_store_data_source_impl.dart';
import 'package:notification/data/data_sources/fire_store_data_sources/i_data_sources/i_notification_service_fire_store_data_source.dart';
import 'package:notification/domain/repositories/notification_repository_fire_store_data_source_impl.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:notification/notification.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:notification/data/data_sources/fire_storage_data_sources/i_data_sources/i_notification_image_service.dart';
import 'package:notification/data/data_sources/fire_storage_data_sources/notification_image_service_fire_storage_data_source_impl.dart';
import 'package:notification/domain/repositories/i_repositories/i_notification_image_repository.dart';
import 'package:notification/domain/repositories/notification_image_repository_fire_storage_data_source_impl.dart';
import 'package:notification/domain/usecases/delete_notification_image.dart';
import 'package:notification/domain/usecases/upload_notification_image.dart';

void registerNotificationGetItDIFireStoreDataSource() {
  /// ----------------- Notification Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<INotificationServiceFireStoreDataSource>(() =>
      NotificationServiceFireStoreDataSourceImpl(
          iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<INotificationRepository>(() =>
      NotificationRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iNotificationServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<INotificationImageService>(() =>
      NotificationImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<INotificationImageRepository>(
      () => NotificationImageRepositoryFireStorageDataSourceImpl(
            iAuthStateServiceFirebaseAuthDataSource: sl(),
            iNotificationImageService: sl(),
            iNotificationServiceFireStoreDataSource: sl(),
          ));
}
