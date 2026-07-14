// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_staff_get_it_di.dart';
import 'register_staff_form_fields_get_it_di.dart';

import 'register_staff_get_it_di_fire_store_data_source.dart';

import 'package:staff/staff.dart';
import 'package:staff/constants/staff_di_keys.dart';

import 'package:staff/applications/data/builders/i_builder/i_staff_data_builder.dart';
import 'package:staff/applications/data/builders/staff_data_builder.dart';

import 'package:staff/applications/managers/staff_data_manager.dart';
import 'package:staff/applications/managers/staff_form_manager.dart';

import 'package:staff/domain/usecases/save_staff.dart';
import 'package:staff/domain/usecases/update_staff.dart';
import 'package:staff/domain/usecases/delete_staff.dart';

import 'package:staff/domain/usecases/get_stream_all_staffs.dart';

import 'package:staff/view_models/staff_list_cubit/staff_list_cubit.dart';
import 'package:staff/view_models/staff_selection_cubit/staff_selection_cubit.dart';
import 'package:staff/view_models/edit_staff_cubit/edit_staff_cubit.dart';
import 'package:staff/view_models/staff_delete_cubit/staff_delete_cubit.dart';

import 'package:staff/view_models/staff_search_cubit/staff_search_cubit.dart';

import 'package:staff/domain/usecases/upload_staff_image.dart';
import 'package:staff/domain/usecases/delete_staff_image.dart';
import 'package:staff/applications/managers/staff_image_manager.dart';
import 'package:staff/applications/managers/staff_image_state_manager.dart';
import 'package:staff/domain/repositories/i_repositories/i_staff_image_repository.dart';

import 'package:staff/data/data_sources/fire_storage_data_sources/i_data_sources/i_staff_image_service.dart';
import 'package:staff/data/data_sources/fire_storage_data_sources/staff_image_service_fire_storage_data_source_impl.dart';
import 'package:staff/domain/repositories/staff_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:staff/config/dependency_injection/register_access_permission_form_fields_get_it_di.dart';
import 'package:staff/config/dependency_injection/register_staff_form_fields_get_it_di.dart';

void registerStaffGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Staff Dependency Injection ----------------

  // 🗄 Data Sources

  registerStaffGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveStaff>(() => SaveStaff(sl()));
  sl.registerLazySingleton<UpdateStaff>(() => UpdateStaff(sl()));
  sl.registerLazySingleton<DeleteStaff>(() => DeleteStaff(sl()));

  sl.registerLazySingleton<GetStreamAllStaffs>(() => GetStreamAllStaffs(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadStaffImage>(() => UploadStaffImage(sl()));
  sl.registerLazySingleton<DeleteStaffImage>(() => DeleteStaffImage(sl()));

  // 🎯 Form Fields & Manager register
  registerAccessPermissionFormFieldsGetItDI();
  registerStaffFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<StaffDataManager>(
    () => StaffDataManager(
      saveStaff: sl<SaveStaff>(),
      updateStaff: sl<UpdateStaff>(),
      deleteStaff: sl<DeleteStaff>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<StaffImageManager>(
    () => StaffImageManager(
      uploadStaffImage: sl<UploadStaffImage>(),
      deleteStaffImage: sl<DeleteStaffImage>(),
    ),
  );

  sl.registerFactory<StaffImageStateManager>(
    () => StaffImageStateManager(
      staffDataBuilder: sl<IStaffDataBuilder>(),
      staffImageManager: sl<StaffImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IStaffDataBuilder>(() => StaffDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeStaffGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<StaffListCubit>(() => StaffListCubit(
      shopSelectionCubit: sl(), getStreamAllStaffs: sl<GetStreamAllStaffs>()));
  sl.registerFactory<StaffSearchCubit>(
      () => StaffSearchCubit(staffListCubit: sl<StaffListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<StaffSelectionCubit>(() => StaffSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<StaffDeleteCubit>(
    () => StaffDeleteCubit(
      staffFormManager: sl<StaffFormManager>(),
      staffDataBuilder: sl<IStaffDataBuilder>(),
      staffDataManager: sl<StaffDataManager>(),
      staffImageStateManager: sl<StaffImageStateManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditStaffCubit>(
    () => EditStaffCubit(
      staffDataBuilder: sl<IStaffDataBuilder>(),
      staffFormManager: sl<StaffFormManager>(),
      staffDataManager: sl<StaffDataManager>(),
      staffImageStateManager: sl<StaffImageStateManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
