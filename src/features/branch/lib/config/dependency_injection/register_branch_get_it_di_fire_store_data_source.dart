import 'package:branch/data/data_sources/fire_store_data_sources/branch_service_fire_store_data_source_impl.dart';
import 'package:branch/data/data_sources/fire_store_data_sources/i_data_sources/i_branch_service_fire_store_data_source.dart';
import 'package:branch/domain/repositories/branch_repository_fire_store_data_source_impl.dart';
import 'package:branch/domain/repositories/i_repositories/i_branch_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:branch/branch.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerBranchGetItDIFireStoreDataSource() {
  /// ----------------- Branch Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IBranchServiceFireStoreDataSource>(() =>
      BranchServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IBranchRepository>(() =>
      BranchRepositoryFireStoreDataSourceImpl(
          iBranchServiceFireStoreDataSource: sl()));
}
