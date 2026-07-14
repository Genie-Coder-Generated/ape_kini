// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_payment_transaction_get_it_di.dart';
import 'register_payment_transaction_form_fields_get_it_di.dart';

import 'register_payment_transaction_get_it_di_fire_store_data_source.dart';

import 'package:payment_transaction/payment_transaction.dart';
import 'package:payment_transaction/constants/payment_transaction_di_keys.dart';

import 'package:payment_transaction/applications/data/builders/i_builder/i_payment_transaction_data_builder.dart';
import 'package:payment_transaction/applications/data/builders/payment_transaction_data_builder.dart';

import 'package:payment_transaction/applications/managers/payment_transaction_data_manager.dart';
import 'package:payment_transaction/applications/managers/payment_transaction_form_manager.dart';

import 'package:payment_transaction/domain/usecases/save_payment_transaction.dart';
import 'package:payment_transaction/domain/usecases/update_payment_transaction.dart';
import 'package:payment_transaction/domain/usecases/delete_payment_transaction.dart';

import 'package:payment_transaction/domain/usecases/get_stream_all_payment_transactions.dart';

import 'package:payment_transaction/view_models/payment_transaction_list_cubit/payment_transaction_list_cubit.dart';
import 'package:payment_transaction/view_models/payment_transaction_selection_cubit/payment_transaction_selection_cubit.dart';
import 'package:payment_transaction/view_models/edit_payment_transaction_cubit/edit_payment_transaction_cubit.dart';
import 'package:payment_transaction/view_models/payment_transaction_delete_cubit/payment_transaction_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:payment_transaction/config/dependency_injection/register_payment_transaction_form_fields_get_it_di.dart';

void registerPaymentTransactionGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- PaymentTransaction Dependency Injection ----------------

  // 🗄 Data Sources

  registerPaymentTransactionGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SavePaymentTransaction>(
      () => SavePaymentTransaction(sl()));
  sl.registerLazySingleton<UpdatePaymentTransaction>(
      () => UpdatePaymentTransaction(sl()));
  sl.registerLazySingleton<DeletePaymentTransaction>(
      () => DeletePaymentTransaction(sl()));

  sl.registerLazySingleton<GetStreamAllPaymentTransactions>(
      () => GetStreamAllPaymentTransactions(sl()));

  // 🎯 Form Fields & Manager register
  registerPaymentTransactionFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<PaymentTransactionDataManager>(
    () => PaymentTransactionDataManager(
      savePaymentTransaction: sl<SavePaymentTransaction>(),
      updatePaymentTransaction: sl<UpdatePaymentTransaction>(),
      deletePaymentTransaction: sl<DeletePaymentTransaction>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IPaymentTransactionDataBuilder>(
      () => PaymentTransactionDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakePaymentTransactionGetItDI();

  // 📡 View Models

  sl.registerFactory<PaymentTransactionListCubit>(() =>
      PaymentTransactionListCubit(
          paymentSelectionCubit: sl(),
          getStreamAllPaymentTransactions:
              sl<GetStreamAllPaymentTransactions>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<PaymentTransactionSelectionCubit>(
      () => PaymentTransactionSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<PaymentTransactionDeleteCubit>(
    () => PaymentTransactionDeleteCubit(
      paymentTransactionFormManager: sl<PaymentTransactionFormManager>(),
      paymentTransactionDataBuilder: sl<IPaymentTransactionDataBuilder>(),
      paymentTransactionDataManager: sl<PaymentTransactionDataManager>(),
      paymentSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditPaymentTransactionCubit>(
    () => EditPaymentTransactionCubit(
      paymentTransactionDataBuilder: sl<IPaymentTransactionDataBuilder>(),
      paymentTransactionFormManager: sl<PaymentTransactionFormManager>(),
      paymentTransactionDataManager: sl<PaymentTransactionDataManager>(),
      paymentSelectionCubit: sl(),
    ),
  );
}
