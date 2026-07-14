import 'package:document/data/data_sources/fire_store_data_sources/document_service_fire_store_data_source_impl.dart';
import 'package:document/data/data_sources/fire_store_data_sources/i_data_sources/i_document_service_fire_store_data_source.dart';
import 'package:document/domain/repositories/document_repository_fire_store_data_source_impl.dart';
import 'package:document/domain/repositories/i_repositories/i_document_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:document/document.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:document/data/data_sources/fire_storage_data_sources/i_data_sources/i_document_image_service.dart';
import 'package:document/data/data_sources/fire_storage_data_sources/document_image_service_fire_storage_data_source_impl.dart';
import 'package:document/domain/repositories/i_repositories/i_document_image_repository.dart';
import 'package:document/domain/repositories/document_image_repository_fire_storage_data_source_impl.dart';
import 'package:document/domain/usecases/delete_document_image.dart';
import 'package:document/domain/usecases/upload_document_image.dart';

void registerDocumentGetItDIFireStoreDataSource() {
  /// ----------------- Document Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IDocumentServiceFireStoreDataSource>(() =>
      DocumentServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IDocumentRepository>(() =>
      DocumentRepositoryFireStoreDataSourceImpl(
          iDocumentServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IDocumentImageService>(() =>
      DocumentImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IDocumentImageRepository>(
      () => DocumentImageRepositoryFireStorageDataSourceImpl(
            iDocumentImageService: sl(),
            iDocumentServiceFireStoreDataSource: sl(),
          ));
}
