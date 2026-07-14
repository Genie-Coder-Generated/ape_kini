import 'package:issue/data/data_sources/fire_store_data_sources/issue_service_fire_store_data_source_impl.dart';
import 'package:issue/data/data_sources/fire_store_data_sources/i_data_sources/i_issue_service_fire_store_data_source.dart';
import 'package:issue/domain/repositories/issue_repository_fire_store_data_source_impl.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:issue/issue.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:issue/data/data_sources/fire_storage_data_sources/i_data_sources/i_issue_image_service.dart';
import 'package:issue/data/data_sources/fire_storage_data_sources/issue_image_service_fire_storage_data_source_impl.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_image_repository.dart';
import 'package:issue/domain/repositories/issue_image_repository_fire_storage_data_source_impl.dart';
import 'package:issue/domain/usecases/delete_issue_image.dart';
import 'package:issue/domain/usecases/upload_issue_image.dart';

void registerIssueGetItDIFireStoreDataSource() {
  /// ----------------- Issue Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IIssueServiceFireStoreDataSource>(
      () => IssueServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IIssueRepository>(() =>
      IssueRepositoryFireStoreDataSourceImpl(
          iIssueServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IIssueImageService>(() =>
      IssueImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IIssueImageRepository>(
      () => IssueImageRepositoryFireStorageDataSourceImpl(
            iIssueImageService: sl(),
            iIssueServiceFireStoreDataSource: sl(),
          ));
}
