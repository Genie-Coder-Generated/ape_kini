import 'package:customer/data/data_sources/fire_store_data_sources/customer_service_fire_store_data_source_impl.dart';
import 'package:customer/data/data_sources/fire_store_data_sources/i_data_sources/i_customer_service_fire_store_data_source.dart';
import 'package:customer/domain/repositories/customer_repository_fire_store_data_source_impl.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:customer/customer.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:customer/data/data_sources/fire_storage_data_sources/i_data_sources/i_customer_image_service.dart';
import 'package:customer/data/data_sources/fire_storage_data_sources/customer_image_service_fire_storage_data_source_impl.dart';
import 'package:customer/domain/repositories/i_repositories/i_customer_image_repository.dart';
import 'package:customer/domain/repositories/customer_image_repository_fire_storage_data_source_impl.dart';
import 'package:customer/domain/usecases/delete_customer_image.dart';
import 'package:customer/domain/usecases/upload_customer_image.dart';

void registerCustomerGetItDIFireStoreDataSource() {
  /// ----------------- Customer Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ICustomerServiceFireStoreDataSource>(() =>
      CustomerServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ICustomerRepository>(() =>
      CustomerRepositoryFireStoreDataSourceImpl(
          iCustomerServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<ICustomerImageService>(() =>
      CustomerImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<ICustomerImageRepository>(
      () => CustomerImageRepositoryFireStorageDataSourceImpl(
            iCustomerImageService: sl(),
            iCustomerServiceFireStoreDataSource: sl(),
          ));
}
