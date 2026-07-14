// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_salary_get_it_di.dart';
import 'register_salary_form_fields_get_it_di.dart';

import 'register_salary_get_it_di_fire_store_data_source.dart';

import 'package:salary/salary.dart';
import 'package:salary/constants/salary_di_keys.dart';

import 'package:salary/applications/data/builders/i_builder/i_salary_data_builder.dart';
import 'package:salary/applications/data/builders/salary_data_builder.dart';

import 'package:salary/applications/managers/salary_data_manager.dart';
import 'package:salary/applications/managers/salary_form_manager.dart';

import 'package:salary/domain/usecases/save_salary.dart';
import 'package:salary/domain/usecases/update_salary.dart';
import 'package:salary/domain/usecases/delete_salary.dart';

import 'package:salary/domain/usecases/get_all_salaries.dart';

import 'package:salary/view_models/salary_list_cubit/salary_list_cubit.dart';
import 'package:salary/view_models/salary_selection_cubit/salary_selection_cubit.dart';
import 'package:salary/view_models/edit_salary_cubit/edit_salary_cubit.dart';
import 'package:salary/view_models/salary_delete_cubit/salary_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:salary/config/dependency_injection/register_salary_form_fields_get_it_di.dart';

void registerSalaryGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Salary Dependency Injection ----------------

  // 🗄 Data Sources

  registerSalaryGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveSalary>(() => SaveSalary(sl()));
  sl.registerLazySingleton<UpdateSalary>(() => UpdateSalary(sl()));
  sl.registerLazySingleton<DeleteSalary>(() => DeleteSalary(sl()));

  sl.registerLazySingleton<GetAllSalaries>(() => GetAllSalaries(sl()));

  // 🎯 Form Fields & Manager register
  registerSalaryFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<SalaryDataManager>(
    () => SalaryDataManager(
      saveSalary: sl<SaveSalary>(),
      updateSalary: sl<UpdateSalary>(),
      deleteSalary: sl<DeleteSalary>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<ISalaryDataBuilder>(() => SalaryDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeSalaryGetItDI();

  // 📡 View Models

  sl.registerFactory<SalaryListCubit>(() => SalaryListCubit(
      shopSelectionCubit: sl(),
      staffSelectionCubit: sl(),
      getAllSalaries: sl<GetAllSalaries>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<SalarySelectionCubit>(() => SalarySelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<SalaryDeleteCubit>(
    () => SalaryDeleteCubit(
      salaryFormManager: sl<SalaryFormManager>(),
      salaryDataBuilder: sl<ISalaryDataBuilder>(),
      salaryDataManager: sl<SalaryDataManager>(),
      shopSelectionCubit: sl(),
      staffSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditSalaryCubit>(
    () => EditSalaryCubit(
      salaryDataBuilder: sl<ISalaryDataBuilder>(),
      salaryFormManager: sl<SalaryFormManager>(),
      salaryDataManager: sl<SalaryDataManager>(),
      shopSelectionCubit: sl(),
      staffSelectionCubit: sl(),
    ),
  );
}
