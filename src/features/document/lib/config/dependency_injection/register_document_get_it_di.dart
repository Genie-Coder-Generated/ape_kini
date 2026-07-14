// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_document_get_it_di.dart';
import 'register_document_form_fields_get_it_di.dart';

import 'register_document_get_it_di_fire_store_data_source.dart';

import 'package:document/document.dart';
import 'package:document/constants/document_di_keys.dart';

import 'package:document/applications/data/builders/i_builder/i_document_data_builder.dart';
import 'package:document/applications/data/builders/document_data_builder.dart';

import 'package:document/applications/managers/document_data_manager.dart';
import 'package:document/applications/managers/document_form_manager.dart';

import 'package:document/domain/usecases/save_document.dart';
import 'package:document/domain/usecases/update_document.dart';
import 'package:document/domain/usecases/delete_document.dart';

import 'package:document/domain/usecases/get_stream_all_documents.dart';

import 'package:document/view_models/document_list_cubit/document_list_cubit.dart';
import 'package:document/view_models/document_selection_cubit/document_selection_cubit.dart';
import 'package:document/view_models/edit_document_cubit/edit_document_cubit.dart';
import 'package:document/view_models/document_delete_cubit/document_delete_cubit.dart';

import 'package:document/domain/usecases/upload_document_image.dart';
import 'package:document/domain/usecases/delete_document_image.dart';
import 'package:document/applications/managers/document_image_manager.dart';
import 'package:document/applications/managers/document_image_state_manager.dart';
import 'package:document/domain/repositories/i_repositories/i_document_image_repository.dart';

import 'package:document/data/data_sources/fire_storage_data_sources/i_data_sources/i_document_image_service.dart';
import 'package:document/data/data_sources/fire_storage_data_sources/document_image_service_fire_storage_data_source_impl.dart';
import 'package:document/domain/repositories/document_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:document/config/dependency_injection/register_document_verification_form_fields_get_it_di.dart';
import 'package:document/config/dependency_injection/register_document_form_fields_get_it_di.dart';

void registerDocumentGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Document Dependency Injection ----------------

  // 🗄 Data Sources

  registerDocumentGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDocument>(() => SaveDocument(sl()));
  sl.registerLazySingleton<UpdateDocument>(() => UpdateDocument(sl()));
  sl.registerLazySingleton<DeleteDocument>(() => DeleteDocument(sl()));

  sl.registerLazySingleton<GetStreamAllDocuments>(
      () => GetStreamAllDocuments(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadDocumentImage>(
      () => UploadDocumentImage(sl()));
  sl.registerLazySingleton<DeleteDocumentImage>(
      () => DeleteDocumentImage(sl()));

  // 🎯 Form Fields & Manager register
  registerDocumentVerificationFormFieldsGetItDI();
  registerDocumentFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DocumentDataManager>(
    () => DocumentDataManager(
      saveDocument: sl<SaveDocument>(),
      updateDocument: sl<UpdateDocument>(),
      deleteDocument: sl<DeleteDocument>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<DocumentImageManager>(
    () => DocumentImageManager(
      uploadDocumentImage: sl<UploadDocumentImage>(),
      deleteDocumentImage: sl<DeleteDocumentImage>(),
    ),
  );

  sl.registerFactory<DocumentImageStateManager>(
    () => DocumentImageStateManager(
      documentDataBuilder: sl<IDocumentDataBuilder>(),
      documentImageManager: sl<DocumentImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDocumentDataBuilder>(() => DocumentDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDocumentGetItDI();

  // 📡 View Models

  sl.registerFactory<DocumentListCubit>(() => DocumentListCubit(
      riderSelectionCubit: sl(),
      getStreamAllDocuments: sl<GetStreamAllDocuments>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DocumentSelectionCubit>(
      () => DocumentSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DocumentDeleteCubit>(
    () => DocumentDeleteCubit(
      documentFormManager: sl<DocumentFormManager>(),
      documentDataBuilder: sl<IDocumentDataBuilder>(),
      documentDataManager: sl<DocumentDataManager>(),
      documentImageStateManager: sl<DocumentImageStateManager>(),
      riderSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDocumentCubit>(
    () => EditDocumentCubit(
      documentDataBuilder: sl<IDocumentDataBuilder>(),
      documentFormManager: sl<DocumentFormManager>(),
      documentDataManager: sl<DocumentDataManager>(),
      documentImageStateManager: sl<DocumentImageStateManager>(),
      riderSelectionCubit: sl(),
    ),
  );
}
