// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_earning_get_it_di.dart';
import 'register_earning_form_fields_get_it_di.dart';

import 'register_earning_get_it_di_fire_store_data_source.dart';

import 'package:earning/earning.dart';
import 'package:earning/constants/earning_di_keys.dart';

import 'package:earning/applications/data/builders/i_builder/i_earning_data_builder.dart';
import 'package:earning/applications/data/builders/earning_data_builder.dart';

import 'package:earning/applications/managers/earning_data_manager.dart';
import 'package:earning/applications/managers/earning_form_manager.dart';

import 'package:earning/domain/usecases/save_earning.dart';
import 'package:earning/domain/usecases/update_earning.dart';
import 'package:earning/domain/usecases/delete_earning.dart';

import 'package:earning/domain/usecases/get_stream_all_earnings.dart';

import 'package:earning/view_models/earning_list_cubit/earning_list_cubit.dart';
import 'package:earning/view_models/earning_selection_cubit/earning_selection_cubit.dart';
import 'package:earning/view_models/edit_earning_cubit/edit_earning_cubit.dart';
import 'package:earning/view_models/earning_delete_cubit/earning_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:earning/config/dependency_injection/register_earning_breakdown_form_fields_get_it_di.dart';
import 'package:earning/config/dependency_injection/register_earning_form_fields_get_it_di.dart';

void registerEarningGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Earning Dependency Injection ----------------

  // 🗄 Data Sources

  registerEarningGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveEarning>(() => SaveEarning(sl()));
  sl.registerLazySingleton<UpdateEarning>(() => UpdateEarning(sl()));
  sl.registerLazySingleton<DeleteEarning>(() => DeleteEarning(sl()));

  sl.registerLazySingleton<GetStreamAllEarnings>(
      () => GetStreamAllEarnings(sl()));

  // 🎯 Form Fields & Manager register
  registerEarningBreakdownFormFieldsGetItDI();
  registerEarningFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<EarningDataManager>(
    () => EarningDataManager(
      saveEarning: sl<SaveEarning>(),
      updateEarning: sl<UpdateEarning>(),
      deleteEarning: sl<DeleteEarning>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IEarningDataBuilder>(() => EarningDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeEarningGetItDI();

  // 📡 View Models

  sl.registerFactory<EarningListCubit>(() => EarningListCubit(
      riderSelectionCubit: sl(),
      getStreamAllEarnings: sl<GetStreamAllEarnings>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<EarningSelectionCubit>(
      () => EarningSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<EarningDeleteCubit>(
    () => EarningDeleteCubit(
      earningFormManager: sl<EarningFormManager>(),
      earningDataBuilder: sl<IEarningDataBuilder>(),
      earningDataManager: sl<EarningDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditEarningCubit>(
    () => EditEarningCubit(
      earningDataBuilder: sl<IEarningDataBuilder>(),
      earningFormManager: sl<EarningFormManager>(),
      earningDataManager: sl<EarningDataManager>(),
      riderSelectionCubit: sl(),
    ),
  );
}
