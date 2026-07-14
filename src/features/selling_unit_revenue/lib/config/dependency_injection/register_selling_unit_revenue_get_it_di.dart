// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_selling_unit_revenue_get_it_di.dart';
import 'register_selling_unit_revenue_form_fields_get_it_di.dart';

import 'register_selling_unit_revenue_get_it_di_fire_store_data_source.dart';

import 'package:selling_unit_revenue/selling_unit_revenue.dart';
import 'package:selling_unit_revenue/constants/selling_unit_revenue_di_keys.dart';

import 'package:selling_unit_revenue/applications/data/builders/i_builder/i_selling_unit_revenue_data_builder.dart';
import 'package:selling_unit_revenue/applications/data/builders/selling_unit_revenue_data_builder.dart';

import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_data_manager.dart';
import 'package:selling_unit_revenue/applications/managers/selling_unit_revenue_form_manager.dart';

import 'package:selling_unit_revenue/domain/usecases/save_selling_unit_revenue.dart';
import 'package:selling_unit_revenue/domain/usecases/update_selling_unit_revenue.dart';
import 'package:selling_unit_revenue/domain/usecases/delete_selling_unit_revenue.dart';

import 'package:selling_unit_revenue/domain/usecases/get_all_selling_unit_revenues.dart';

import 'package:selling_unit_revenue/view_models/selling_unit_revenue_list_cubit/selling_unit_revenue_list_cubit.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_selection_cubit/selling_unit_revenue_selection_cubit.dart';
import 'package:selling_unit_revenue/view_models/edit_selling_unit_revenue_cubit/edit_selling_unit_revenue_cubit.dart';
import 'package:selling_unit_revenue/view_models/selling_unit_revenue_delete_cubit/selling_unit_revenue_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:selling_unit_revenue/config/dependency_injection/register_selling_unit_revenue_form_fields_get_it_di.dart';

void registerSellingUnitRevenueGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- SellingUnitRevenue Dependency Injection ----------------

  // 🗄 Data Sources

  registerSellingUnitRevenueGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSellingUnitRevenue>(
      () => SaveSellingUnitRevenue(sl()));
  sl.registerLazySingleton<UpdateSellingUnitRevenue>(
      () => UpdateSellingUnitRevenue(sl()));
  sl.registerLazySingleton<DeleteSellingUnitRevenue>(
      () => DeleteSellingUnitRevenue(sl()));

  sl.registerLazySingleton<GetAllSellingUnitRevenues>(
      () => GetAllSellingUnitRevenues(sl()));

  // 🎯 Form Fields & Manager register
  registerSellingUnitRevenueFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SellingUnitRevenueDataManager>(
    () => SellingUnitRevenueDataManager(
      saveSellingUnitRevenue: sl<SaveSellingUnitRevenue>(),
      updateSellingUnitRevenue: sl<UpdateSellingUnitRevenue>(),
      deleteSellingUnitRevenue: sl<DeleteSellingUnitRevenue>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISellingUnitRevenueDataBuilder>(
      () => SellingUnitRevenueDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSellingUnitRevenueGetItDI();

  // 📡 View Models

  sl.registerFactory<SellingUnitRevenueListCubit>(() =>
      SellingUnitRevenueListCubit(
          shopSelectionCubit: sl(),
          productSelectionCubit: sl(),
          getAllSellingUnitRevenues: sl<GetAllSellingUnitRevenues>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SellingUnitRevenueSelectionCubit>(
      () => SellingUnitRevenueSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SellingUnitRevenueDeleteCubit>(
    () => SellingUnitRevenueDeleteCubit(
      sellingUnitRevenueFormManager: sl<SellingUnitRevenueFormManager>(),
      sellingUnitRevenueDataBuilder: sl<ISellingUnitRevenueDataBuilder>(),
      sellingUnitRevenueDataManager: sl<SellingUnitRevenueDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSellingUnitRevenueCubit>(
    () => EditSellingUnitRevenueCubit(
      sellingUnitRevenueDataBuilder: sl<ISellingUnitRevenueDataBuilder>(),
      sellingUnitRevenueFormManager: sl<SellingUnitRevenueFormManager>(),
      sellingUnitRevenueDataManager: sl<SellingUnitRevenueDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );
}
