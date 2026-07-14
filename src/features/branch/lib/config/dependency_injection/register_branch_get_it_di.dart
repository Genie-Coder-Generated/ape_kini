// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_branch_get_it_di.dart';
import 'register_branch_form_fields_get_it_di.dart';

import 'register_branch_get_it_di_fire_store_data_source.dart';

import 'package:branch/branch.dart';
import 'package:branch/constants/branch_di_keys.dart';

import 'package:branch/applications/data/builders/i_builder/i_branch_data_builder.dart';
import 'package:branch/applications/data/builders/branch_data_builder.dart';

import 'package:branch/applications/managers/branch_data_manager.dart';
import 'package:branch/applications/managers/branch_form_manager.dart';

import 'package:branch/domain/usecases/save_branch.dart';
import 'package:branch/domain/usecases/update_branch.dart';
import 'package:branch/domain/usecases/delete_branch.dart';

import 'package:branch/domain/usecases/get_stream_all_branchs.dart';

import 'package:branch/view_models/branch_list_cubit/branch_list_cubit.dart';
import 'package:branch/view_models/branch_selection_cubit/branch_selection_cubit.dart';
import 'package:branch/view_models/edit_branch_cubit/edit_branch_cubit.dart';
import 'package:branch/view_models/branch_delete_cubit/branch_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:branch/config/dependency_injection/register_operating_hours_form_fields_get_it_di.dart';
import 'package:branch/config/dependency_injection/register_branch_form_fields_get_it_di.dart';

void registerBranchGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Branch Dependency Injection ----------------

  // 🗄 Data Sources

  registerBranchGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveBranch>(() => SaveBranch(sl()));
  sl.registerLazySingleton<UpdateBranch>(() => UpdateBranch(sl()));
  sl.registerLazySingleton<DeleteBranch>(() => DeleteBranch(sl()));

  sl.registerLazySingleton<GetStreamAllBranchs>(
      () => GetStreamAllBranchs(sl()));

  // 🎯 Form Fields & Manager register
  registerOperatingHoursFormFieldsGetItDI();
  registerBranchFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<BranchDataManager>(
    () => BranchDataManager(
      saveBranch: sl<SaveBranch>(),
      updateBranch: sl<UpdateBranch>(),
      deleteBranch: sl<DeleteBranch>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IBranchDataBuilder>(() => BranchDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeBranchGetItDI();

  // 📡 View Models

  sl.registerFactory<BranchListCubit>(() => BranchListCubit(
      shopSelectionCubit: sl(),
      getStreamAllBranchs: sl<GetStreamAllBranchs>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<BranchSelectionCubit>(() => BranchSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<BranchDeleteCubit>(
    () => BranchDeleteCubit(
      branchFormManager: sl<BranchFormManager>(),
      branchDataBuilder: sl<IBranchDataBuilder>(),
      branchDataManager: sl<BranchDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditBranchCubit>(
    () => EditBranchCubit(
      branchDataBuilder: sl<IBranchDataBuilder>(),
      branchFormManager: sl<BranchFormManager>(),
      branchDataManager: sl<BranchDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
