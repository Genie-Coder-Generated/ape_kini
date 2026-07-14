// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_attendance_get_it_di.dart';
import 'register_attendance_form_fields_get_it_di.dart';

import 'register_attendance_get_it_di_fire_store_data_source.dart';

import 'package:attendance/attendance.dart';
import 'package:attendance/constants/attendance_di_keys.dart';

import 'package:attendance/applications/data/builders/i_builder/i_attendance_data_builder.dart';
import 'package:attendance/applications/data/builders/attendance_data_builder.dart';

import 'package:attendance/applications/managers/attendance_data_manager.dart';
import 'package:attendance/applications/managers/attendance_form_manager.dart';

import 'package:attendance/domain/usecases/save_attendance.dart';
import 'package:attendance/domain/usecases/update_attendance.dart';
import 'package:attendance/domain/usecases/delete_attendance.dart';

import 'package:attendance/domain/usecases/get_all_attendances.dart';

import 'package:attendance/view_models/attendance_list_cubit/attendance_list_cubit.dart';
import 'package:attendance/view_models/attendance_selection_cubit/attendance_selection_cubit.dart';
import 'package:attendance/view_models/edit_attendance_cubit/edit_attendance_cubit.dart';
import 'package:attendance/view_models/attendance_delete_cubit/attendance_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:attendance/config/dependency_injection/register_attendance_form_fields_get_it_di.dart';

void registerAttendanceGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- Attendance Dependency Injection ----------------

  // 🗄 Data Sources

  registerAttendanceGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveAttendance>(() => SaveAttendance(sl()));
  sl.registerLazySingleton<UpdateAttendance>(() => UpdateAttendance(sl()));
  sl.registerLazySingleton<DeleteAttendance>(() => DeleteAttendance(sl()));

  sl.registerLazySingleton<GetAllAttendances>(() => GetAllAttendances(sl()));

  // 🎯 Form Fields & Manager register
  registerAttendanceFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<AttendanceDataManager>(
    () => AttendanceDataManager(
      saveAttendance: sl<SaveAttendance>(),
      updateAttendance: sl<UpdateAttendance>(),
      deleteAttendance: sl<DeleteAttendance>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IAttendanceDataBuilder>(
      () => AttendanceDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeAttendanceGetItDI();

  // 📡 View Models

  sl.registerFactory<AttendanceListCubit>(() => AttendanceListCubit(
      shopSelectionCubit: sl(), getAllAttendances: sl<GetAllAttendances>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<AttendanceSelectionCubit>(
      () => AttendanceSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<AttendanceDeleteCubit>(
    () => AttendanceDeleteCubit(
      attendanceFormManager: sl<AttendanceFormManager>(),
      attendanceDataBuilder: sl<IAttendanceDataBuilder>(),
      attendanceDataManager: sl<AttendanceDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditAttendanceCubit>(
    () => EditAttendanceCubit(
      attendanceDataBuilder: sl<IAttendanceDataBuilder>(),
      attendanceFormManager: sl<AttendanceFormManager>(),
      attendanceDataManager: sl<AttendanceDataManager>(),
      shopSelectionCubit: sl(),
    ),
  );
}
