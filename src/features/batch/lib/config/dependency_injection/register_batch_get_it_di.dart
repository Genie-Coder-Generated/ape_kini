// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_batch_get_it_di.dart';
import 'register_batch_form_fields_get_it_di.dart';

import 'register_batch_get_it_di_fire_store_data_source.dart';

import 'package:batch/batch.dart';
import 'package:batch/constants/batch_di_keys.dart';

import 'package:batch/applications/data/builders/i_builder/i_batch_data_builder.dart';
import 'package:batch/applications/data/builders/batch_data_builder.dart';

import 'package:batch/applications/managers/batch_data_manager.dart';
import 'package:batch/applications/managers/batch_form_manager.dart';

import 'package:batch/domain/usecases/save_batch.dart';
import 'package:batch/domain/usecases/update_batch.dart';
import 'package:batch/domain/usecases/delete_batch.dart';

import 'package:batch/domain/usecases/get_all_batchs.dart';

import 'package:batch/view_models/batch_list_cubit/batch_list_cubit.dart';
import 'package:batch/view_models/batch_selection_cubit/batch_selection_cubit.dart';
import 'package:batch/view_models/edit_batch_cubit/edit_batch_cubit.dart';
import 'package:batch/view_models/batch_delete_cubit/batch_delete_cubit.dart';

import 'package:batch/view_models/batch_search_cubit/batch_search_cubit.dart';

// Form Fields & Manager imports
import 'package:batch/config/dependency_injection/register_batch_form_fields_get_it_di.dart';

void registerBatchGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Batch Dependency Injection ----------------

  // 🗄 Data Sources

  registerBatchGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveBatch>(() => SaveBatch(sl()));
  sl.registerLazySingleton<UpdateBatch>(() => UpdateBatch(sl()));
  sl.registerLazySingleton<DeleteBatch>(() => DeleteBatch(sl()));

  sl.registerLazySingleton<GetAllBatchs>(() => GetAllBatchs(sl()));

  // 🎯 Form Fields & Manager register
  registerBatchFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<BatchDataManager>(
    () => BatchDataManager(
      saveBatch: sl<SaveBatch>(),
      updateBatch: sl<UpdateBatch>(),
      deleteBatch: sl<DeleteBatch>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IBatchDataBuilder>(() => BatchDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeBatchGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<BatchListCubit>(() => BatchListCubit(
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
      getAllBatchs: sl<GetAllBatchs>()));
  sl.registerFactory<BatchSearchCubit>(
      () => BatchSearchCubit(batchListCubit: sl<BatchListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<BatchSelectionCubit>(() => BatchSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<BatchDeleteCubit>(
    () => BatchDeleteCubit(
      batchFormManager: sl<BatchFormManager>(),
      batchDataBuilder: sl<IBatchDataBuilder>(),
      batchDataManager: sl<BatchDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditBatchCubit>(
    () => EditBatchCubit(
      batchDataBuilder: sl<IBatchDataBuilder>(),
      batchFormManager: sl<BatchFormManager>(),
      batchDataManager: sl<BatchDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );
}
