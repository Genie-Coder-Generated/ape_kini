// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_admin_get_it_di.dart';
import 'register_admin_form_fields_get_it_di.dart';

import 'register_admin_get_it_di_fire_store_data_source.dart';

import 'package:admin/admin.dart';
import 'package:admin/constants/admin_di_keys.dart';

import 'package:admin/applications/data/builders/i_builder/i_admin_data_builder.dart';
import 'package:admin/applications/data/builders/admin_data_builder.dart';

import 'package:admin/applications/managers/admin_data_manager.dart';
import 'package:admin/applications/managers/admin_form_manager.dart';

import 'package:admin/domain/usecases/save_admin.dart';
import 'package:admin/domain/usecases/update_admin.dart';
import 'package:admin/domain/usecases/delete_admin.dart';

import 'package:admin/domain/usecases/get_stream_all_admins.dart';

import 'package:admin/view_models/admin_list_cubit/admin_list_cubit.dart';
import 'package:admin/view_models/admin_selection_cubit/admin_selection_cubit.dart';
import 'package:admin/view_models/edit_admin_cubit/edit_admin_cubit.dart';
import 'package:admin/view_models/admin_delete_cubit/admin_delete_cubit.dart';

import 'package:admin/domain/usecases/upload_admin_image.dart';
import 'package:admin/domain/usecases/delete_admin_image.dart';
import 'package:admin/applications/managers/admin_image_manager.dart';
import 'package:admin/applications/managers/admin_image_state_manager.dart';
import 'package:admin/domain/repositories/i_repositories/i_admin_image_repository.dart';

import 'package:admin/data/data_sources/fire_storage_data_sources/i_data_sources/i_admin_image_service.dart';
import 'package:admin/data/data_sources/fire_storage_data_sources/admin_image_service_fire_storage_data_source_impl.dart';
import 'package:admin/domain/repositories/admin_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:admin/config/dependency_injection/register_admin_form_fields_get_it_di.dart';

void registerAdminGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Admin Dependency Injection ----------------

  // 🗄 Data Sources

  registerAdminGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveAdmin>(() => SaveAdmin(sl()));
  sl.registerLazySingleton<UpdateAdmin>(() => UpdateAdmin(sl()));
  sl.registerLazySingleton<DeleteAdmin>(() => DeleteAdmin(sl()));

  sl.registerLazySingleton<GetStreamAllAdmins>(() => GetStreamAllAdmins(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadAdminImage>(() => UploadAdminImage(sl()));
  sl.registerLazySingleton<DeleteAdminImage>(() => DeleteAdminImage(sl()));

  // 🎯 Form Fields & Manager register
  registerAdminFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<AdminDataManager>(
    () => AdminDataManager(
      saveAdmin: sl<SaveAdmin>(),
      updateAdmin: sl<UpdateAdmin>(),
      deleteAdmin: sl<DeleteAdmin>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<AdminImageManager>(
    () => AdminImageManager(
      uploadAdminImage: sl<UploadAdminImage>(),
      deleteAdminImage: sl<DeleteAdminImage>(),
    ),
  );

  sl.registerFactory<AdminImageStateManager>(
    () => AdminImageStateManager(
      adminDataBuilder: sl<IAdminDataBuilder>(),
      adminImageManager: sl<AdminImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IAdminDataBuilder>(() => AdminDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeAdminGetItDI();

  // 📡 View Models

  sl.registerFactory<AdminListCubit>(
      () => AdminListCubit(getStreamAllAdmins: sl<GetStreamAllAdmins>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<AdminSelectionCubit>(() => AdminSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<AdminDeleteCubit>(
    () => AdminDeleteCubit(
      adminFormManager: sl<AdminFormManager>(),
      adminDataBuilder: sl<IAdminDataBuilder>(),
      adminDataManager: sl<AdminDataManager>(),
      adminImageStateManager: sl<AdminImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditAdminCubit>(
    () => EditAdminCubit(
      adminDataBuilder: sl<IAdminDataBuilder>(),
      adminFormManager: sl<AdminFormManager>(),
      adminDataManager: sl<AdminDataManager>(),
      adminImageStateManager: sl<AdminImageStateManager>(),
    ),
  );
}
