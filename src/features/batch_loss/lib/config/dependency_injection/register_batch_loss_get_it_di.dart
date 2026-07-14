// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_batch_loss_get_it_di.dart';
import 'register_batch_loss_form_fields_get_it_di.dart';

import 'register_batch_loss_get_it_di_fire_store_data_source.dart';

import 'package:batch_loss/batch_loss.dart';
import 'package:batch_loss/constants/batch_loss_di_keys.dart';

import 'package:batch_loss/applications/data/builders/i_builder/i_batch_loss_data_builder.dart';
import 'package:batch_loss/applications/data/builders/batch_loss_data_builder.dart';

import 'package:batch_loss/applications/managers/batch_loss_data_manager.dart';
import 'package:batch_loss/applications/managers/batch_loss_form_manager.dart';

import 'package:batch_loss/domain/usecases/save_batch_loss.dart';
import 'package:batch_loss/domain/usecases/update_batch_loss.dart';
import 'package:batch_loss/domain/usecases/delete_batch_loss.dart';

import 'package:batch_loss/domain/usecases/get_all_batch_losss.dart';

import 'package:batch_loss/view_models/batch_loss_list_cubit/batch_loss_list_cubit.dart';
import 'package:batch_loss/view_models/batch_loss_selection_cubit/batch_loss_selection_cubit.dart';
import 'package:batch_loss/view_models/edit_batch_loss_cubit/edit_batch_loss_cubit.dart';
import 'package:batch_loss/view_models/batch_loss_delete_cubit/batch_loss_delete_cubit.dart';

import 'package:batch_loss/view_models/batch_loss_search_cubit/batch_loss_search_cubit.dart';

import 'package:batch_loss/domain/usecases/upload_batch_loss_image.dart';
import 'package:batch_loss/domain/usecases/delete_batch_loss_image.dart';
import 'package:batch_loss/applications/managers/batch_loss_image_manager.dart';
import 'package:batch_loss/applications/managers/batch_loss_image_state_manager.dart';
import 'package:batch_loss/domain/repositories/i_repositories/i_batch_loss_image_repository.dart';

import 'package:batch_loss/data/data_sources/fire_storage_data_sources/i_data_sources/i_batch_loss_image_service.dart';
import 'package:batch_loss/data/data_sources/fire_storage_data_sources/batch_loss_image_service_fire_storage_data_source_impl.dart';
import 'package:batch_loss/domain/repositories/batch_loss_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:batch_loss/config/dependency_injection/register_supplier_return_form_fields_get_it_di.dart';
import 'package:batch_loss/config/dependency_injection/register_return_policy_form_fields_get_it_di.dart';
import 'package:batch_loss/config/dependency_injection/register_batch_loss_form_fields_get_it_di.dart';

void registerBatchLossGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- BatchLoss Dependency Injection ----------------

  // 🗄 Data Sources

  registerBatchLossGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveBatchLoss>(() => SaveBatchLoss(sl()));
  sl.registerLazySingleton<UpdateBatchLoss>(() => UpdateBatchLoss(sl()));
  sl.registerLazySingleton<DeleteBatchLoss>(() => DeleteBatchLoss(sl()));

  sl.registerLazySingleton<GetAllBatchLosss>(() => GetAllBatchLosss(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadBatchLossImage>(
      () => UploadBatchLossImage(sl()));
  sl.registerLazySingleton<DeleteBatchLossImage>(
      () => DeleteBatchLossImage(sl()));

  // 🎯 Form Fields & Manager register
  registerSupplierReturnFormFieldsGetItDI();
  registerReturnPolicyFormFieldsGetItDI();
  registerBatchLossFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<BatchLossDataManager>(
    () => BatchLossDataManager(
      saveBatchLoss: sl<SaveBatchLoss>(),
      updateBatchLoss: sl<UpdateBatchLoss>(),
      deleteBatchLoss: sl<DeleteBatchLoss>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<BatchLossImageManager>(
    () => BatchLossImageManager(
      uploadBatchLossImage: sl<UploadBatchLossImage>(),
      deleteBatchLossImage: sl<DeleteBatchLossImage>(),
    ),
  );

  sl.registerFactory<BatchLossImageStateManager>(
    () => BatchLossImageStateManager(
      batchLossDataBuilder: sl<IBatchLossDataBuilder>(),
      batchLossImageManager: sl<BatchLossImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IBatchLossDataBuilder>(() => BatchLossDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeBatchLossGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<BatchLossListCubit>(() => BatchLossListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getAllBatchLosss: sl<GetAllBatchLosss>()));
  sl.registerFactory<BatchLossSearchCubit>(
      () => BatchLossSearchCubit(batchLossListCubit: sl<BatchLossListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<BatchLossSelectionCubit>(
      () => BatchLossSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<BatchLossDeleteCubit>(
    () => BatchLossDeleteCubit(
      batchLossFormManager: sl<BatchLossFormManager>(),
      batchLossDataBuilder: sl<IBatchLossDataBuilder>(),
      batchLossDataManager: sl<BatchLossDataManager>(),
      batchLossImageStateManager: sl<BatchLossImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditBatchLossCubit>(
    () => EditBatchLossCubit(
      batchLossDataBuilder: sl<IBatchLossDataBuilder>(),
      batchLossFormManager: sl<BatchLossFormManager>(),
      batchLossDataManager: sl<BatchLossDataManager>(),
      batchLossImageStateManager: sl<BatchLossImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
