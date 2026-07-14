// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_revenue_get_it_di.dart';
import 'register_revenue_form_fields_get_it_di.dart';

import 'register_revenue_get_it_di_fire_store_data_source.dart';

import 'package:revenue/revenue.dart';
import 'package:revenue/constants/revenue_di_keys.dart';

import 'package:revenue/applications/data/builders/i_builder/i_revenue_data_builder.dart';
import 'package:revenue/applications/data/builders/revenue_data_builder.dart';

import 'package:revenue/applications/managers/revenue_data_manager.dart';
import 'package:revenue/applications/managers/revenue_form_manager.dart';

import 'package:revenue/domain/usecases/save_revenue.dart';
import 'package:revenue/domain/usecases/update_revenue.dart';
import 'package:revenue/domain/usecases/delete_revenue.dart';

import 'package:revenue/domain/usecases/get_all_revenues.dart';

import 'package:revenue/view_models/revenue_list_cubit/revenue_list_cubit.dart';
import 'package:revenue/view_models/revenue_selection_cubit/revenue_selection_cubit.dart';
import 'package:revenue/view_models/edit_revenue_cubit/edit_revenue_cubit.dart';
import 'package:revenue/view_models/revenue_delete_cubit/revenue_delete_cubit.dart';

import 'package:revenue/view_models/revenue_search_cubit/revenue_search_cubit.dart';

// Form Fields & Manager imports
import 'package:revenue/config/dependency_injection/register_revenue_form_fields_get_it_di.dart';

void registerRevenueGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Revenue Dependency Injection ----------------

  // 🗄 Data Sources

  registerRevenueGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveRevenue>(() => SaveRevenue(sl()));
  sl.registerLazySingleton<UpdateRevenue>(() => UpdateRevenue(sl()));
  sl.registerLazySingleton<DeleteRevenue>(() => DeleteRevenue(sl()));

  sl.registerLazySingleton<GetAllRevenues>(() => GetAllRevenues(sl()));

  // 🎯 Form Fields & Manager register
  registerRevenueFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<RevenueDataManager>(
    () => RevenueDataManager(
      saveRevenue: sl<SaveRevenue>(),
      updateRevenue: sl<UpdateRevenue>(),
      deleteRevenue: sl<DeleteRevenue>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IRevenueDataBuilder>(() => RevenueDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeRevenueGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<RevenueListCubit>(() => RevenueListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getAllRevenues: sl<GetAllRevenues>()));
  sl.registerFactory<RevenueSearchCubit>(
      () => RevenueSearchCubit(revenueListCubit: sl<RevenueListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<RevenueSelectionCubit>(
      () => RevenueSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<RevenueDeleteCubit>(
    () => RevenueDeleteCubit(
      revenueFormManager: sl<RevenueFormManager>(),
      revenueDataBuilder: sl<IRevenueDataBuilder>(),
      revenueDataManager: sl<RevenueDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditRevenueCubit>(
    () => EditRevenueCubit(
      revenueDataBuilder: sl<IRevenueDataBuilder>(),
      revenueFormManager: sl<RevenueFormManager>(),
      revenueDataManager: sl<RevenueDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
