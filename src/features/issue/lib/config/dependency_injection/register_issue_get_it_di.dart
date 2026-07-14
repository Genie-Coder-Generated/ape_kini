// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_issue_get_it_di.dart';
import 'register_issue_form_fields_get_it_di.dart';

import 'register_issue_get_it_di_fire_store_data_source.dart';

import 'package:issue/issue.dart';
import 'package:issue/constants/issue_di_keys.dart';

import 'package:issue/applications/data/builders/i_builder/i_issue_data_builder.dart';
import 'package:issue/applications/data/builders/issue_data_builder.dart';

import 'package:issue/applications/managers/issue_data_manager.dart';
import 'package:issue/applications/managers/issue_form_manager.dart';

import 'package:issue/domain/usecases/save_issue.dart';
import 'package:issue/domain/usecases/update_issue.dart';
import 'package:issue/domain/usecases/delete_issue.dart';

import 'package:issue/domain/usecases/get_stream_all_issues.dart';

import 'package:issue/view_models/issue_list_cubit/issue_list_cubit.dart';
import 'package:issue/view_models/issue_selection_cubit/issue_selection_cubit.dart';
import 'package:issue/view_models/edit_issue_cubit/edit_issue_cubit.dart';
import 'package:issue/view_models/issue_delete_cubit/issue_delete_cubit.dart';

import 'package:issue/domain/usecases/upload_issue_image.dart';
import 'package:issue/domain/usecases/delete_issue_image.dart';
import 'package:issue/applications/managers/issue_image_manager.dart';
import 'package:issue/applications/managers/issue_image_state_manager.dart';
import 'package:issue/domain/repositories/i_repositories/i_issue_image_repository.dart';

import 'package:issue/data/data_sources/fire_storage_data_sources/i_data_sources/i_issue_image_service.dart';
import 'package:issue/data/data_sources/fire_storage_data_sources/issue_image_service_fire_storage_data_source_impl.dart';
import 'package:issue/domain/repositories/issue_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:issue/config/dependency_injection/register_issue_comment_form_fields_get_it_di.dart';
import 'package:issue/config/dependency_injection/register_issue_attachment_form_fields_get_it_di.dart';
import 'package:issue/config/dependency_injection/register_issue_form_fields_get_it_di.dart';

void registerIssueGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Issue Dependency Injection ----------------

  // 🗄 Data Sources

  registerIssueGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveIssue>(() => SaveIssue(sl()));
  sl.registerLazySingleton<UpdateIssue>(() => UpdateIssue(sl()));
  sl.registerLazySingleton<DeleteIssue>(() => DeleteIssue(sl()));

  sl.registerLazySingleton<GetStreamAllIssues>(() => GetStreamAllIssues(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadIssueImage>(() => UploadIssueImage(sl()));
  sl.registerLazySingleton<DeleteIssueImage>(() => DeleteIssueImage(sl()));

  // 🎯 Form Fields & Manager register
  registerIssueCommentFormFieldsGetItDI();
  registerIssueAttachmentFormFieldsGetItDI();
  registerIssueFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<IssueDataManager>(
    () => IssueDataManager(
      saveIssue: sl<SaveIssue>(),
      updateIssue: sl<UpdateIssue>(),
      deleteIssue: sl<DeleteIssue>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<IssueImageManager>(
    () => IssueImageManager(
      uploadIssueImage: sl<UploadIssueImage>(),
      deleteIssueImage: sl<DeleteIssueImage>(),
    ),
  );

  sl.registerFactory<IssueImageStateManager>(
    () => IssueImageStateManager(
      issueDataBuilder: sl<IIssueDataBuilder>(),
      issueImageManager: sl<IssueImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IIssueDataBuilder>(() => IssueDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeIssueGetItDI();

  // 📡 View Models

  sl.registerFactory<IssueListCubit>(
      () => IssueListCubit(getStreamAllIssues: sl<GetStreamAllIssues>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<IssueSelectionCubit>(() => IssueSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<IssueDeleteCubit>(
    () => IssueDeleteCubit(
      issueFormManager: sl<IssueFormManager>(),
      issueDataBuilder: sl<IIssueDataBuilder>(),
      issueDataManager: sl<IssueDataManager>(),
      issueImageStateManager: sl<IssueImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditIssueCubit>(
    () => EditIssueCubit(
      issueDataBuilder: sl<IIssueDataBuilder>(),
      issueFormManager: sl<IssueFormManager>(),
      issueDataManager: sl<IssueDataManager>(),
      issueImageStateManager: sl<IssueImageStateManager>(),
    ),
  );
}
