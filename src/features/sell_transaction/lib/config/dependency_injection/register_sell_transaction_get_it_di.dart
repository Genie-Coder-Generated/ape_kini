// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_sell_transaction_get_it_di.dart';
import 'register_sell_transaction_form_fields_get_it_di.dart';

import 'register_sell_transaction_get_it_di_fire_store_data_source.dart';

import 'package:sell_transaction/sell_transaction.dart';
import 'package:sell_transaction/constants/sell_transaction_di_keys.dart';

import 'package:sell_transaction/applications/data/builders/i_builder/i_sell_transaction_data_builder.dart';
import 'package:sell_transaction/applications/data/builders/sell_transaction_data_builder.dart';

import 'package:sell_transaction/applications/managers/sell_transaction_data_manager.dart';
import 'package:sell_transaction/applications/managers/sell_transaction_form_manager.dart';

import 'package:sell_transaction/domain/usecases/save_sell_transaction.dart';
import 'package:sell_transaction/domain/usecases/update_sell_transaction.dart';
import 'package:sell_transaction/domain/usecases/delete_sell_transaction.dart';

import 'package:sell_transaction/domain/usecases/get_all_sell_transactions.dart';

import 'package:sell_transaction/view_models/sell_transaction_list_cubit/sell_transaction_list_cubit.dart';
import 'package:sell_transaction/view_models/sell_transaction_selection_cubit/sell_transaction_selection_cubit.dart';
import 'package:sell_transaction/view_models/edit_sell_transaction_cubit/edit_sell_transaction_cubit.dart';
import 'package:sell_transaction/view_models/sell_transaction_delete_cubit/sell_transaction_delete_cubit.dart';

import 'package:sell_transaction/view_models/sell_transaction_search_cubit/sell_transaction_search_cubit.dart';

// Form Fields & Manager imports
import 'package:sell_transaction/config/dependency_injection/register_sell_transaction_batch_form_fields_get_it_di.dart';
import 'package:sell_transaction/config/dependency_injection/register_sell_transaction_form_fields_get_it_di.dart';

void registerSellTransactionGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- SellTransaction Dependency Injection ----------------

  // 🗄 Data Sources

  registerSellTransactionGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSellTransaction>(
      () => SaveSellTransaction(sl()));
  sl.registerLazySingleton<UpdateSellTransaction>(
      () => UpdateSellTransaction(sl()));
  sl.registerLazySingleton<DeleteSellTransaction>(
      () => DeleteSellTransaction(sl()));

  sl.registerLazySingleton<GetAllSellTransactions>(
      () => GetAllSellTransactions(sl()));

  // 🎯 Form Fields & Manager register
  registerSellTransactionBatchFormFieldsGetItDI();
  registerSellTransactionFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SellTransactionDataManager>(
    () => SellTransactionDataManager(
      saveSellTransaction: sl<SaveSellTransaction>(),
      updateSellTransaction: sl<UpdateSellTransaction>(),
      deleteSellTransaction: sl<DeleteSellTransaction>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISellTransactionDataBuilder>(
      () => SellTransactionDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSellTransactionGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<SellTransactionListCubit>(() =>
      SellTransactionListCubit(
          shopSelectionCubit: sl(),
          branchSelectionCubit: sl(),
          getAllSellTransactions: sl<GetAllSellTransactions>()));
  sl.registerFactory<SellTransactionSearchCubit>(() =>
      SellTransactionSearchCubit(
          sellTransactionListCubit: sl<SellTransactionListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SellTransactionSelectionCubit>(
      () => SellTransactionSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SellTransactionDeleteCubit>(
    () => SellTransactionDeleteCubit(
      sellTransactionFormManager: sl<SellTransactionFormManager>(),
      sellTransactionDataBuilder: sl<ISellTransactionDataBuilder>(),
      sellTransactionDataManager: sl<SellTransactionDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSellTransactionCubit>(
    () => EditSellTransactionCubit(
      sellTransactionDataBuilder: sl<ISellTransactionDataBuilder>(),
      sellTransactionFormManager: sl<SellTransactionFormManager>(),
      sellTransactionDataManager: sl<SellTransactionDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
