// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_due_get_it_di.dart';
import 'register_due_form_fields_get_it_di.dart';

import 'register_due_get_it_di_fire_store_data_source.dart';

import 'package:due/due.dart';
import 'package:due/constants/due_di_keys.dart';

import 'package:due/applications/data/builders/i_builder/i_due_data_builder.dart';
import 'package:due/applications/data/builders/due_data_builder.dart';

import 'package:due/applications/managers/due_data_manager.dart';
import 'package:due/applications/managers/due_form_manager.dart';

import 'package:due/domain/usecases/save_due.dart';
import 'package:due/domain/usecases/update_due.dart';
import 'package:due/domain/usecases/delete_due.dart';

import 'package:due/domain/usecases/get_stream_all_dues.dart';

import 'package:due/view_models/due_list_cubit/due_list_cubit.dart';
import 'package:due/view_models/due_selection_cubit/due_selection_cubit.dart';
import 'package:due/view_models/edit_due_cubit/edit_due_cubit.dart';
import 'package:due/view_models/due_delete_cubit/due_delete_cubit.dart';

import 'package:due/domain/usecases/upload_due_image.dart';
import 'package:due/domain/usecases/delete_due_image.dart';
import 'package:due/applications/managers/due_image_manager.dart';
import 'package:due/applications/managers/due_image_state_manager.dart';
import 'package:due/domain/repositories/i_repositories/i_due_image_repository.dart';

import 'package:due/data/data_sources/fire_storage_data_sources/i_data_sources/i_due_image_service.dart';
import 'package:due/data/data_sources/fire_storage_data_sources/due_image_service_fire_storage_data_source_impl.dart';
import 'package:due/domain/repositories/due_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:due/config/dependency_injection/register_due_form_fields_get_it_di.dart';

void registerDueGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Due Dependency Injection ----------------

  // 🗄 Data Sources

  registerDueGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveDue>(() => SaveDue(sl()));
  sl.registerLazySingleton<UpdateDue>(() => UpdateDue(sl()));
  sl.registerLazySingleton<DeleteDue>(() => DeleteDue(sl()));

  sl.registerLazySingleton<GetStreamAllDues>(() => GetStreamAllDues(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadDueImage>(() => UploadDueImage(sl()));
  sl.registerLazySingleton<DeleteDueImage>(() => DeleteDueImage(sl()));

  // 🎯 Form Fields & Manager register
  registerDueFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<DueDataManager>(
    () => DueDataManager(
      saveDue: sl<SaveDue>(),
      updateDue: sl<UpdateDue>(),
      deleteDue: sl<DeleteDue>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<DueImageManager>(
    () => DueImageManager(
      uploadDueImage: sl<UploadDueImage>(),
      deleteDueImage: sl<DeleteDueImage>(),
    ),
  );

  sl.registerFactory<DueImageStateManager>(
    () => DueImageStateManager(
      dueDataBuilder: sl<IDueDataBuilder>(),
      dueImageManager: sl<DueImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IDueDataBuilder>(() => DueDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeDueGetItDI();

  // 📡 View Models

  sl.registerFactory<DueListCubit>(() => DueListCubit(
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
      getStreamAllDues: sl<GetStreamAllDues>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<DueSelectionCubit>(() => DueSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<DueDeleteCubit>(
    () => DueDeleteCubit(
      dueFormManager: sl<DueFormManager>(),
      dueDataBuilder: sl<IDueDataBuilder>(),
      dueDataManager: sl<DueDataManager>(),
      dueImageStateManager: sl<DueImageStateManager>(),
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditDueCubit>(
    () => EditDueCubit(
      dueDataBuilder: sl<IDueDataBuilder>(),
      dueFormManager: sl<DueFormManager>(),
      dueDataManager: sl<DueDataManager>(),
      dueImageStateManager: sl<DueImageStateManager>(),
      shopSelectionCubit: sl(),
      customerSelectionCubit: sl(),
      createdBySelectionCubit: sl(),
    ),
  );
}
