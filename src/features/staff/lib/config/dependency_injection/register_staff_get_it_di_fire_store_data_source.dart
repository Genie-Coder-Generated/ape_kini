import 'package:staff/data/data_sources/fire_store_data_sources/staff_service_fire_store_data_source_impl.dart';
import 'package:staff/data/data_sources/fire_store_data_sources/i_data_sources/i_staff_service_fire_store_data_source.dart';
import 'package:staff/domain/repositories/staff_repository_fire_store_data_source_impl.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:staff/staff.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:staff/data/data_sources/fire_storage_data_sources/i_data_sources/i_staff_image_service.dart';
import 'package:staff/data/data_sources/fire_storage_data_sources/staff_image_service_fire_storage_data_source_impl.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_image_repository.dart';
import 'package:staff/domain/repositories/staff_image_repository_fire_storage_data_source_impl.dart';
import 'package:staff/domain/usecases/delete_staff_image.dart';
import 'package:staff/domain/usecases/upload_staff_image.dart';

void registerStaffGetItDIFireStoreDataSource() {
  /// ----------------- Staff Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IStaffServiceFireStoreDataSource>(
      () => StaffServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IStaffRepository>(() =>
      StaffRepositoryFireStoreDataSourceImpl(
          iStaffServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IStaffImageService>(() =>
      StaffImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IStaffImageRepository>(
      () => StaffImageRepositoryFireStorageDataSourceImpl(
            iStaffImageService: sl(),
            iStaffServiceFireStoreDataSource: sl(),
          ));
}
