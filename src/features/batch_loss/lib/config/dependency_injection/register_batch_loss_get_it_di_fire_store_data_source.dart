import 'package:batch_loss/data/data_sources/fire_store_data_sources/batch_loss_service_fire_store_data_source_impl.dart';
import 'package:batch_loss/data/data_sources/fire_store_data_sources/i_data_sources/i_batch_loss_service_fire_store_data_source.dart';
import 'package:batch_loss/domain/repositories/batch_loss_repository_fire_store_data_source_impl.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:batch_loss/batch_loss.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:batch_loss/data/data_sources/fire_storage_data_sources/i_data_sources/i_batch_loss_image_service.dart';
import 'package:batch_loss/data/data_sources/fire_storage_data_sources/batch_loss_image_service_fire_storage_data_source_impl.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_image_repository.dart';
import 'package:batch_loss/domain/repositories/batch_loss_image_repository_fire_storage_data_source_impl.dart';
import 'package:batch_loss/domain/usecases/delete_batch_loss_image.dart';
import 'package:batch_loss/domain/usecases/upload_batch_loss_image.dart';

void registerBatchLossGetItDIFireStoreDataSource() {
  /// ----------------- BatchLoss Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IBatchLossServiceFireStoreDataSource>(() =>
      BatchLossServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IBatchLossRepository>(() =>
      BatchLossRepositoryFireStoreDataSourceImpl(
          iBatchLossServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IBatchLossImageService>(() =>
      BatchLossImageServiceFireStorageDataSourceImpl(
          iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IBatchLossImageRepository>(
      () => BatchLossImageRepositoryFireStorageDataSourceImpl(
            iBatchLossImageService: sl(),
            iBatchLossServiceFireStoreDataSource: sl(),
          ));
}
