// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_cash_get_it_di.dart';
import 'register_cash_form_fields_get_it_di.dart';

import 'register_cash_get_it_di_fire_store_data_source.dart';

import 'package:cash/cash.dart';
import 'package:cash/constants/cash_di_keys.dart';

import 'package:cash/applications/data/builders/i_builder/i_cash_data_builder.dart';
import 'package:cash/applications/data/builders/cash_data_builder.dart';

import 'package:cash/applications/managers/cash_data_manager.dart';
import 'package:cash/applications/managers/cash_form_manager.dart';

import 'package:cash/domain/usecases/save_cash.dart';
import 'package:cash/domain/usecases/update_cash.dart';
import 'package:cash/domain/usecases/delete_cash.dart';

import 'package:cash/domain/usecases/get_stream_all_cashs.dart';

import 'package:cash/view_models/cash_list_cubit/cash_list_cubit.dart';
import 'package:cash/view_models/cash_selection_cubit/cash_selection_cubit.dart';
import 'package:cash/view_models/edit_cash_cubit/edit_cash_cubit.dart';
import 'package:cash/view_models/cash_delete_cubit/cash_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:cash/config/dependency_injection/register_cash_form_fields_get_it_di.dart';

void registerCashGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Cash Dependency Injection ----------------

  // 🗄 Data Sources

  registerCashGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveCash>(() => SaveCash(sl()));
  sl.registerLazySingleton<UpdateCash>(() => UpdateCash(sl()));
  sl.registerLazySingleton<DeleteCash>(() => DeleteCash(sl()));

  sl.registerLazySingleton<GetStreamAllCashs>(() => GetStreamAllCashs(sl()));

  // 🎯 Form Fields & Manager register
  registerCashFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<CashDataManager>(
    () => CashDataManager(
      saveCash: sl<SaveCash>(),
      updateCash: sl<UpdateCash>(),
      deleteCash: sl<DeleteCash>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ICashDataBuilder>(() => CashDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeCashGetItDI();

  // 📡 View Models

  sl.registerFactory<CashListCubit>(() => CashListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getStreamAllCashs: sl<GetStreamAllCashs>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<CashSelectionCubit>(() => CashSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<CashDeleteCubit>(
    () => CashDeleteCubit(
      cashFormManager: sl<CashFormManager>(),
      cashDataBuilder: sl<ICashDataBuilder>(),
      cashDataManager: sl<CashDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditCashCubit>(
    () => EditCashCubit(
      cashDataBuilder: sl<ICashDataBuilder>(),
      cashFormManager: sl<CashFormManager>(),
      cashDataManager: sl<CashDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
