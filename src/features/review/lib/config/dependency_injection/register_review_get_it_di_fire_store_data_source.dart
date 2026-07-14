import 'package:review/data/data_sources/fire_store_data_sources/review_service_fire_store_data_source_impl.dart';
import 'package:review/data/data_sources/fire_store_data_sources/i_data_sources/i_review_service_fire_store_data_source.dart';
import 'package:review/domain/repositories/review_repository_fire_store_data_source_impl.dart';
import 'package:review/domain/repositories/i_repositories/i_review_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:review/review.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:review/data/data_sources/fire_storage_data_sources/i_data_sources/i_review_image_service.dart';
import 'package:review/data/data_sources/fire_storage_data_sources/review_image_service_fire_storage_data_source_impl.dart';
import 'package:review/domain/repositories/i_repositories/i_review_image_repository.dart';
import 'package:review/domain/repositories/review_image_repository_fire_storage_data_source_impl.dart';
import 'package:review/domain/usecases/delete_review_image.dart';
import 'package:review/domain/usecases/upload_review_image.dart';

void registerReviewGetItDIFireStoreDataSource() {
  /// ----------------- Review Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IReviewServiceFireStoreDataSource>(() =>
      ReviewServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IReviewRepository>(() =>
      ReviewRepositoryFireStoreDataSourceImpl(
          iReviewServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IReviewImageService>(() =>
      ReviewImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IReviewImageRepository>(
      () => ReviewImageRepositoryFireStorageDataSourceImpl(
            iReviewImageService: sl(),
            iReviewServiceFireStoreDataSource: sl(),
          ));
}
