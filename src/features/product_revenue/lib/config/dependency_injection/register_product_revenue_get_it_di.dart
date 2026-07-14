// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_product_revenue_get_it_di.dart';
import 'register_product_revenue_form_fields_get_it_di.dart';

import 'register_product_revenue_get_it_di_fire_store_data_source.dart';

import 'package:product_revenue/product_revenue.dart';
import 'package:product_revenue/constants/product_revenue_di_keys.dart';

import 'package:product_revenue/applications/data/builders/i_builder/i_product_revenue_data_builder.dart';
import 'package:product_revenue/applications/data/builders/product_revenue_data_builder.dart';

import 'package:product_revenue/applications/managers/product_revenue_data_manager.dart';
import 'package:product_revenue/applications/managers/product_revenue_form_manager.dart';

import 'package:product_revenue/domain/usecases/save_product_revenue.dart';
import 'package:product_revenue/domain/usecases/update_product_revenue.dart';
import 'package:product_revenue/domain/usecases/delete_product_revenue.dart';

import 'package:product_revenue/domain/usecases/get_all_product_revenues.dart';

import 'package:product_revenue/view_models/product_revenue_list_cubit/product_revenue_list_cubit.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';
import 'package:product_revenue/view_models/edit_product_revenue_cubit/edit_product_revenue_cubit.dart';
import 'package:product_revenue/view_models/product_revenue_delete_cubit/product_revenue_delete_cubit.dart';

import 'package:product_revenue/view_models/product_revenue_search_cubit/product_revenue_search_cubit.dart';

// Form Fields & Manager imports
import 'package:product_revenue/config/dependency_injection/register_product_revenue_form_fields_get_it_di.dart';

void registerProductRevenueGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ProductRevenue Dependency Injection ----------------

  // 🗄 Data Sources

  registerProductRevenueGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveProductRevenue>(() => SaveProductRevenue(sl()));
  sl.registerLazySingleton<UpdateProductRevenue>(
      () => UpdateProductRevenue(sl()));
  sl.registerLazySingleton<DeleteProductRevenue>(
      () => DeleteProductRevenue(sl()));

  sl.registerLazySingleton<GetAllProductRevenues>(
      () => GetAllProductRevenues(sl()));

  // 🎯 Form Fields & Manager register
  registerProductRevenueFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ProductRevenueDataManager>(
    () => ProductRevenueDataManager(
      saveProductRevenue: sl<SaveProductRevenue>(),
      updateProductRevenue: sl<UpdateProductRevenue>(),
      deleteProductRevenue: sl<DeleteProductRevenue>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IProductRevenueDataBuilder>(
      () => ProductRevenueDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeProductRevenueGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<ProductRevenueListCubit>(() =>
      ProductRevenueListCubit(
          shopSelectionCubit: sl(),
          productSelectionCubit: sl(),
          getAllProductRevenues: sl<GetAllProductRevenues>()));
  sl.registerFactory<ProductRevenueSearchCubit>(() => ProductRevenueSearchCubit(
      productRevenueListCubit: sl<ProductRevenueListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ProductRevenueSelectionCubit>(
      () => ProductRevenueSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ProductRevenueDeleteCubit>(
    () => ProductRevenueDeleteCubit(
      productRevenueFormManager: sl<ProductRevenueFormManager>(),
      productRevenueDataBuilder: sl<IProductRevenueDataBuilder>(),
      productRevenueDataManager: sl<ProductRevenueDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditProductRevenueCubit>(
    () => EditProductRevenueCubit(
      productRevenueDataBuilder: sl<IProductRevenueDataBuilder>(),
      productRevenueFormManager: sl<ProductRevenueFormManager>(),
      productRevenueDataManager: sl<ProductRevenueDataManager>(),
      shopSelectionCubit: sl(),
      productSelectionCubit: sl(),
    ),
  );
}
