import 'package:salary/data/data_sources/fire_store_data_sources/salary_service_fire_store_data_source_impl.dart';
import 'package:salary/data/data_sources/fire_store_data_sources/i_data_sources/i_salary_service_fire_store_data_source.dart';
import 'package:salary/domain/repositories/salary_repository_fire_store_data_source_impl.dart';
import 'package:salary/domain/repositories/i_repositories/i_salary_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:salary/salary.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerSalaryGetItDIFireStoreDataSource() {
  /// ----------------- Salary Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<ISalaryServiceFireStoreDataSource>(() =>
      SalaryServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<ISalaryRepository>(() =>
      SalaryRepositoryFireStoreDataSourceImpl(
          iSalaryServiceFireStoreDataSource: sl()));
}
