// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_refund_transaction_get_it_di.dart';
import 'register_refund_transaction_form_fields_get_it_di.dart';

import 'register_refund_transaction_get_it_di_fire_store_data_source.dart';

import 'package:refund_transaction/refund_transaction.dart';
import 'package:refund_transaction/constants/refund_transaction_di_keys.dart';

import 'package:refund_transaction/applications/data/builders/i_builder/i_refund_transaction_data_builder.dart';
import 'package:refund_transaction/applications/data/builders/refund_transaction_data_builder.dart';

import 'package:refund_transaction/applications/managers/refund_transaction_data_manager.dart';
import 'package:refund_transaction/applications/managers/refund_transaction_form_manager.dart';

import 'package:refund_transaction/domain/usecases/save_refund_transaction.dart';
import 'package:refund_transaction/domain/usecases/update_refund_transaction.dart';
import 'package:refund_transaction/domain/usecases/delete_refund_transaction.dart';

import 'package:refund_transaction/domain/usecases/get_all_refund_transactions.dart';

import 'package:refund_transaction/view_models/refund_transaction_list_cubit/refund_transaction_list_cubit.dart';
import 'package:refund_transaction/view_models/refund_transaction_selection_cubit/refund_transaction_selection_cubit.dart';
import 'package:refund_transaction/view_models/edit_refund_transaction_cubit/edit_refund_transaction_cubit.dart';
import 'package:refund_transaction/view_models/refund_transaction_delete_cubit/refund_transaction_delete_cubit.dart';

import 'package:refund_transaction/view_models/refund_transaction_search_cubit/refund_transaction_search_cubit.dart';

// Form Fields & Manager imports
import 'package:refund_transaction/config/dependency_injection/register_refund_batch_form_fields_get_it_di.dart';
import 'package:refund_transaction/config/dependency_injection/register_refund_transaction_form_fields_get_it_di.dart';

void registerRefundTransactionGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- RefundTransaction Dependency Injection ----------------

  // 🗄 Data Sources

  registerRefundTransactionGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveRefundTransaction>(
      () => SaveRefundTransaction(sl()));
  sl.registerLazySingleton<UpdateRefundTransaction>(
      () => UpdateRefundTransaction(sl()));
  sl.registerLazySingleton<DeleteRefundTransaction>(
      () => DeleteRefundTransaction(sl()));

  sl.registerLazySingleton<GetAllRefundTransactions>(
      () => GetAllRefundTransactions(sl()));

  // 🎯 Form Fields & Manager register
  registerRefundBatchFormFieldsGetItDI();
  registerRefundTransactionFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<RefundTransactionDataManager>(
    () => RefundTransactionDataManager(
      saveRefundTransaction: sl<SaveRefundTransaction>(),
      updateRefundTransaction: sl<UpdateRefundTransaction>(),
      deleteRefundTransaction: sl<DeleteRefundTransaction>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IRefundTransactionDataBuilder>(
      () => RefundTransactionDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeRefundTransactionGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<RefundTransactionListCubit>(() =>
      RefundTransactionListCubit(
          shopSelectionCubit: sl(),
          branchSelectionCubit: sl(),
          getAllRefundTransactions: sl<GetAllRefundTransactions>()));
  sl.registerFactory<RefundTransactionSearchCubit>(() =>
      RefundTransactionSearchCubit(
          refundTransactionListCubit: sl<RefundTransactionListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<RefundTransactionSelectionCubit>(
      () => RefundTransactionSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<RefundTransactionDeleteCubit>(
    () => RefundTransactionDeleteCubit(
      refundTransactionFormManager: sl<RefundTransactionFormManager>(),
      refundTransactionDataBuilder: sl<IRefundTransactionDataBuilder>(),
      refundTransactionDataManager: sl<RefundTransactionDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditRefundTransactionCubit>(
    () => EditRefundTransactionCubit(
      refundTransactionDataBuilder: sl<IRefundTransactionDataBuilder>(),
      refundTransactionFormManager: sl<RefundTransactionFormManager>(),
      refundTransactionDataManager: sl<RefundTransactionDataManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );
}
