import 'package:attendance/data/data_sources/fire_store_data_sources/attendance_service_fire_store_data_source_impl.dart';
import 'package:attendance/data/data_sources/fire_store_data_sources/i_data_sources/i_attendance_service_fire_store_data_source.dart';
import 'package:attendance/domain/repositories/attendance_repository_fire_store_data_source_impl.dart';
import 'package:attendance/domain/repositories/i_repositories/i_attendance_repository.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:attendance/attendance.dart';
// import 'package:register/register.dart';
import 'package:i_validator/i_validator.dart';

void registerAttendanceGetItDIFireStoreDataSource() {
  /// ----------------- Attendance Fire Data Source GetIt DI ------------------

  // Services
  sl.registerLazySingleton<IAttendanceServiceFireStoreDataSource>(() =>
      AttendanceServiceFireStoreDataSourceImpl(iFireStoreDbCrudService: sl()));

  // Repositories
  sl.registerLazySingleton<IAttendanceRepository>(() =>
      AttendanceRepositoryFireStoreDataSourceImpl(
          iAuthStateServiceFirebaseAuthDataSource: sl(),
          iAttendanceServiceFireStoreDataSource: sl()));
}
