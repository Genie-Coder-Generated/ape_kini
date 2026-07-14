// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_expense_get_it_di.dart';
import 'register_expense_form_fields_get_it_di.dart';

import 'register_expense_get_it_di_fire_store_data_source.dart';

import 'package:expense/expense.dart';
import 'package:expense/constants/expense_di_keys.dart';

import 'package:expense/applications/data/builders/i_builder/i_expense_data_builder.dart';
import 'package:expense/applications/data/builders/expense_data_builder.dart';

import 'package:expense/applications/managers/expense_data_manager.dart';
import 'package:expense/applications/managers/expense_form_manager.dart';

import 'package:expense/domain/usecases/save_expense.dart';
import 'package:expense/domain/usecases/update_expense.dart';
import 'package:expense/domain/usecases/delete_expense.dart';

import 'package:expense/domain/usecases/get_stream_all_expenses.dart';

import 'package:expense/view_models/expense_list_cubit/expense_list_cubit.dart';
import 'package:expense/view_models/expense_selection_cubit/expense_selection_cubit.dart';
import 'package:expense/view_models/edit_expense_cubit/edit_expense_cubit.dart';
import 'package:expense/view_models/expense_delete_cubit/expense_delete_cubit.dart';

import 'package:expense/view_models/expense_search_cubit/expense_search_cubit.dart';

import 'package:expense/domain/usecases/upload_expense_image.dart';
import 'package:expense/domain/usecases/delete_expense_image.dart';
import 'package:expense/applications/managers/expense_image_manager.dart';
import 'package:expense/applications/managers/expense_image_state_manager.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_image_repository.dart';

import 'package:expense/data/data_sources/fire_storage_data_sources/i_data_sources/i_expense_image_service.dart';
import 'package:expense/data/data_sources/fire_storage_data_sources/expense_image_service_fire_storage_data_source_impl.dart';
import 'package:expense/domain/repositories/expense_image_repository_fire_storage_data_source_impl.dart';

// Form Fields & Manager imports
import 'package:expense/config/dependency_injection/register_expense_form_fields_get_it_di.dart';

void registerExpenseGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Expense Dependency Injection ----------------

  // 🗄 Data Sources

  registerExpenseGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveExpense>(() => SaveExpense(sl()));
  sl.registerLazySingleton<UpdateExpense>(() => UpdateExpense(sl()));
  sl.registerLazySingleton<DeleteExpense>(() => DeleteExpense(sl()));

  sl.registerLazySingleton<GetStreamAllExpenses>(
      () => GetStreamAllExpenses(sl()));

  // 🖼 Image Use Cases
  sl.registerLazySingleton<UploadExpenseImage>(() => UploadExpenseImage(sl()));
  sl.registerLazySingleton<DeleteExpenseImage>(() => DeleteExpenseImage(sl()));

  // 🎯 Form Fields & Manager register
  registerExpenseFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ExpenseDataManager>(
    () => ExpenseDataManager(
      saveExpense: sl<SaveExpense>(),
      updateExpense: sl<UpdateExpense>(),
      deleteExpense: sl<DeleteExpense>(),
    ),
  );

  // 🖼 Image Manager
  sl.registerLazySingleton<ExpenseImageManager>(
    () => ExpenseImageManager(
      uploadExpenseImage: sl<UploadExpenseImage>(),
      deleteExpenseImage: sl<DeleteExpenseImage>(),
    ),
  );

  sl.registerFactory<ExpenseImageStateManager>(
    () => ExpenseImageStateManager(
      expenseDataBuilder: sl<IExpenseDataBuilder>(),
      expenseImageManager: sl<ExpenseImageManager>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IExpenseDataBuilder>(() => ExpenseDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeExpenseGetItDI();

  // 📡 View Models

  sl.registerLazySingleton<ExpenseListCubit>(() => ExpenseListCubit(
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      getStreamAllExpenses: sl<GetStreamAllExpenses>()));
  sl.registerFactory<ExpenseSearchCubit>(
      () => ExpenseSearchCubit(expenseListCubit: sl<ExpenseListCubit>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ExpenseSelectionCubit>(
      () => ExpenseSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ExpenseDeleteCubit>(
    () => ExpenseDeleteCubit(
      expenseFormManager: sl<ExpenseFormManager>(),
      expenseDataBuilder: sl<IExpenseDataBuilder>(),
      expenseDataManager: sl<ExpenseDataManager>(),
      expenseImageStateManager: sl<ExpenseImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditExpenseCubit>(
    () => EditExpenseCubit(
      expenseDataBuilder: sl<IExpenseDataBuilder>(),
      expenseFormManager: sl<ExpenseFormManager>(),
      expenseDataManager: sl<ExpenseDataManager>(),
      expenseImageStateManager: sl<ExpenseImageStateManager>(),
      shopSelectionCubit: sl(),
      branchSelectionCubit: sl(),
      recordedBySelectionCubit: sl(),
    ),
  );
}
