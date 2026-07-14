import 'package:expense/data/data_sources/fire_store_data_sources/expense_service_fire_store_data_source_impl.dart';
import 'package:expense/data/data_sources/fire_store_data_sources/i_data_sources/i_expense_service_fire_store_data_source.dart';
import 'package:expense/domain/repositories/expense_repository_fire_store_data_source_impl.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:expense/expense.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

import 'package:expense/data/data_sources/fire_storage_data_sources/i_data_sources/i_expense_image_service.dart';
import 'package:expense/data/data_sources/fire_storage_data_sources/expense_image_service_fire_storage_data_source_impl.dart';
import 'package:expense/domain/repositories/i_repositories/i_expense_image_repository.dart';
import 'package:expense/domain/repositories/expense_image_repository_fire_storage_data_source_impl.dart';
import 'package:expense/domain/usecases/delete_expense_image.dart';
import 'package:expense/domain/usecases/upload_expense_image.dart';

void registerExpenseGetItDIFireStoreDataSource() {
  /// ----------------- Expense Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IExpenseServiceFireStoreDataSource>(() =>
      ExpenseServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IExpenseRepository>(() =>
      ExpenseRepositoryFireStoreDataSourceImpl(
          iExpenseServiceFireStoreDataSource: sl()));

  // Image Service
  sl.registerLazySingleton<IExpenseImageService>(() =>
      ExpenseImageServiceFireStorageDataSourceImpl(iFireStorageService: sl()));

  // Image Repository
  sl.registerLazySingleton<IExpenseImageRepository>(
      () => ExpenseImageRepositoryFireStorageDataSourceImpl(
            iExpenseImageService: sl(),
            iExpenseServiceFireStoreDataSource: sl(),
          ));
}
