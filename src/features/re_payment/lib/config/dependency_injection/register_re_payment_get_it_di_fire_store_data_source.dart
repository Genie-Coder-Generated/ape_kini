import 'package:re_payment/data/data_sources/fire_store_data_sources/re_payment_service_fire_store_data_source_impl.dart';
import 'package:re_payment/data/data_sources/fire_store_data_sources/i_data_sources/i_re_payment_service_fire_store_data_source.dart';
import 'package:re_payment/domain/repositories/re_payment_repository_fire_store_data_source_impl.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:re_payment/re_payment.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:re_payment/data/data_sources/fire_storage_data_sources/i_data_sources/i_re_payment_image_service.dart';
import 'package:re_payment/data/data_sources/fire_storage_data_sources/re_payment_image_service_fire_storage_data_source_impl.dart';
import 'package:re_payment/domain/repositories/i_repositories/i_re_payment_image_repository.dart';
import 'package:re_payment/domain/repositories/re_payment_image_repository_fire_storage_data_source_impl.dart';
import 'package:re_payment/domain/usecases/delete_re_payment_image.dart';
import 'package:re_payment/domain/usecases/upload_re_payment_image.dart';

void registerRePaymentGetItDIFireStoreDataSource() {
  /// ----------------- RePayment Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IRePaymentServiceFireStoreDataSource>(() =>
      RePaymentServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IRePaymentRepository>(() =>
      RePaymentRepositoryFireStoreDataSourceImpl(
          iRePaymentServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IRePaymentImageService>(() =>
      RePaymentImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IRePaymentImageRepository>(
      () => RePaymentImageRepositoryFireStorageDataSourceImpl(
            iRePaymentImageService: sl(),
            iRePaymentServiceFireStoreDataSource: sl(),
          ));
}
