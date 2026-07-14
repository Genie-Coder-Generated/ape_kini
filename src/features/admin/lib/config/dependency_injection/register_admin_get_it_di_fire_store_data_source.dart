import 'package:admin/data/data_sources/fire_store_data_sources/admin_service_fire_store_data_source_impl.dart';
import 'package:admin/data/data_sources/fire_store_data_sources/i_data_sources/i_admin_service_fire_store_data_source.dart';
import 'package:admin/domain/repositories/admin_repository_fire_store_data_source_impl.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:admin/admin.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:admin/data/data_sources/fire_storage_data_sources/i_data_sources/i_admin_image_service.dart';
import 'package:admin/data/data_sources/fire_storage_data_sources/admin_image_service_fire_storage_data_source_impl.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_image_repository.dart';
import 'package:admin/domain/repositories/admin_image_repository_fire_storage_data_source_impl.dart';
import 'package:admin/domain/usecases/delete_admin_image.dart';
import 'package:admin/domain/usecases/upload_admin_image.dart';

void registerAdminGetItDIFireStoreDataSource() {
  /// ----------------- Admin Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IAdminServiceFireStoreDataSource>(
      () => AdminServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IAdminRepository>(() =>
      AdminRepositoryFireStoreDataSourceImpl(
          iAdminServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IAdminImageService>(() =>
      AdminImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IAdminImageRepository>(
      () => AdminImageRepositoryFireStorageDataSourceImpl(
            iAdminImageService: sl(),
            iAdminServiceFireStoreDataSource: sl(),
          ));
}
