// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_rider_get_it_di.dart';
import 'register_rider_form_fields_get_it_di.dart';

import 'register_rider_get_it_di_fire_store_data_source.dart';

import 'package:rider/rider.dart';
import 'package:rider/constants/rider_di_keys.dart';

import 'package:rider/applications/data/builders/i_builder/i_rider_data_builder.dart';
import 'package:rider/applications/data/builders/rider_data_builder.dart';

import 'package:rider/applications/managers/rider_data_manager.dart';
import 'package:rider/applications/managers/rider_form_manager.dart';

import 'package:rider/domain/usecases/save_rider.dart';
import 'package:rider/domain/usecases/update_rider.dart';
import 'package:rider/domain/usecases/delete_rider.dart';

import 'package:rider/domain/usecases/get_stream_all_riders.dart';

import 'package:rider/view_models/rider_list_cubit/rider_list_cubit.dart';
import 'package:rider/view_models/rider_selection_cubit/rider_selection_cubit.dart';
import 'package:rider/view_models/edit_rider_cubit/edit_rider_cubit.dart';
import 'package:rider/view_models/rider_delete_cubit/rider_delete_cubit.dart';

import 'package:rider/domain/usecases/upload_rider_image.dart';
import 'package:rider/domain/usecases/delete_rider_image.dart';
import 'package:rider/applications/managers/rider_image_manager.dart';
import 'package:rider/applications/managers/rider_image_state_manager.dart';
import 'package:rider/domain/repositories/i_repositories/i_rider_image_repository.dart';

import 'package:rider/data/data_sources/fire_storage_data_sources/i_data_sources/i_rider_image_service.dart';
import 'package:rider/data/data_sources/fire_storage_data_sources/rider_image_service_fire_storage_data_source_impl.dart';
import 'package:rider/domain/repositories/rider_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:rider/config/dependency_injection/register_rider_form_fields_get_it_di.dart';

void registerRiderGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Rider Dependency Injection ----------------

  // 🗄 Data Sources

  registerRiderGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveRider>(() => SaveRider(sl()));
  sl.registerLazySingleton<UpdateRider>(() => UpdateRider(sl()));
  sl.registerLazySingleton<DeleteRider>(() => DeleteRider(sl()));

  sl.registerLazySingleton<GetStreamAllRiders>(() => GetStreamAllRiders(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadRiderImage>(() => UploadRiderImage(sl()));
  sl.registerLazySingleton<DeleteRiderImage>(() => DeleteRiderImage(sl()));

  // 🎯 Form Fields & Manager register
  registerRiderFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<RiderDataManager>(
    () => RiderDataManager(
      saveRider: sl<SaveRider>(),
      updateRider: sl<UpdateRider>(),
      deleteRider: sl<DeleteRider>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<RiderImageManager>(
    () => RiderImageManager(
      uploadRiderImage: sl<UploadRiderImage>(),
      deleteRiderImage: sl<DeleteRiderImage>(),
    ),
  );

  sl.registerFactory<RiderImageStateManager>(
    () => RiderImageStateManager(
      riderDataBuilder: sl<IRiderDataBuilder>(),
      riderImageManager: sl<RiderImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IRiderDataBuilder>(() => RiderDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeRiderGetItDI();

  // 📡 View Models

  sl.registerFactory<RiderListCubit>(
      () => RiderListCubit(getStreamAllRiders: sl<GetStreamAllRiders>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<RiderSelectionCubit>(() => RiderSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<RiderDeleteCubit>(
    () => RiderDeleteCubit(
      riderFormManager: sl<RiderFormManager>(),
      riderDataBuilder: sl<IRiderDataBuilder>(),
      riderDataManager: sl<RiderDataManager>(),
      riderImageStateManager: sl<RiderImageStateManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditRiderCubit>(
    () => EditRiderCubit(
      riderDataBuilder: sl<IRiderDataBuilder>(),
      riderFormManager: sl<RiderFormManager>(),
      riderDataManager: sl<RiderDataManager>(),
      riderImageStateManager: sl<RiderImageStateManager>(),
    ),
  );
}
