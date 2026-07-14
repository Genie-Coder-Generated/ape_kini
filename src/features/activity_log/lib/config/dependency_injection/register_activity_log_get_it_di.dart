// Todo! add imports
import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';

import 'register_fake_activity_log_get_it_di.dart';
import 'register_activity_log_form_fields_get_it_di.dart';

import 'register_activity_log_get_it_di_fire_store_data_source.dart';

import 'package:activity_log/activity_log.dart';
import 'package:activity_log/constants/activity_log_di_keys.dart';

import 'package:activity_log/applications/data/builders/i_builder/i_activity_log_data_builder.dart';
import 'package:activity_log/applications/data/builders/activity_log_data_builder.dart';

import 'package:activity_log/applications/managers/activity_log_data_manager.dart';
import 'package:activity_log/applications/managers/activity_log_form_manager.dart';

import 'package:activity_log/domain/usecases/save_activity_log.dart';
import 'package:activity_log/domain/usecases/update_activity_log.dart';
import 'package:activity_log/domain/usecases/delete_activity_log.dart';

import 'package:activity_log/domain/usecases/get_stream_all_activity_logs.dart';

import 'package:activity_log/view_models/activity_log_list_cubit/activity_log_list_cubit.dart';
import 'package:activity_log/view_models/activity_log_selection_cubit/activity_log_selection_cubit.dart';
import 'package:activity_log/view_models/edit_activity_log_cubit/edit_activity_log_cubit.dart';
import 'package:activity_log/view_models/activity_log_delete_cubit/activity_log_delete_cubit.dart';

// Form Fields & Manager imports
import 'package:activity_log/config/dependency_injection/register_audit_log_change_form_fields_get_it_di.dart';
import 'package:activity_log/config/dependency_injection/register_activity_log_form_fields_get_it_di.dart';

void registerActivityLogGetItDI() {
  // Todo! add register DB GetItDI
  // 🚀 ---------------- ActivityLog Dependency Injection ----------------

  // 🗄 Data Sources

  registerActivityLogGetItDIFireStoreDataSource();

  // 🧠 Domain Use Cases
  sl.registerLazySingleton<SaveActivityLog>(() => SaveActivityLog(sl()));
  sl.registerLazySingleton<UpdateActivityLog>(() => UpdateActivityLog(sl()));
  sl.registerLazySingleton<DeleteActivityLog>(() => DeleteActivityLog(sl()));

  sl.registerLazySingleton<GetStreamAllActivityLogs>(
      () => GetStreamAllActivityLogs(sl()));

  // 🎯 Form Fields & Manager register
  registerAuditLogChangeFormFieldsGetItDI();
  registerActivityLogFormFieldsGetItDI();

  // Todo! add register Manager GetItDI
  // 📦 Data Manager
  sl.registerLazySingleton<ActivityLogDataManager>(
    () => ActivityLogDataManager(
      saveActivityLog: sl<SaveActivityLog>(),
      updateActivityLog: sl<UpdateActivityLog>(),
      deleteActivityLog: sl<DeleteActivityLog>(),
    ),
  );

  // 🧩 Data Builders
  sl.registerLazySingleton<IActivityLogDataBuilder>(
      () => ActivityLogDataBuilder());

  // 🧪 Mock / Fake Layer (optional)
  // ⚠️ Remove if not needed
  registerFakeActivityLogGetItDI();

  // 📡 View Models

  sl.registerFactory<ActivityLogListCubit>(() => ActivityLogListCubit(
      getStreamAllActivityLogs: sl<GetStreamAllActivityLogs>()));

  // 🎯 Selection Cubit
  sl.registerLazySingleton<ActivityLogSelectionCubit>(
      () => ActivityLogSelectionCubit());

  // 🗑 Delete Cubit
  sl.registerFactory<ActivityLogDeleteCubit>(
    () => ActivityLogDeleteCubit(
      activityLogFormManager: sl<ActivityLogFormManager>(),
      activityLogDataBuilder: sl<IActivityLogDataBuilder>(),
      activityLogDataManager: sl<ActivityLogDataManager>(),
    ),
  );

  // ✏️ Edit Cubit
  sl.registerFactory<EditActivityLogCubit>(
    () => EditActivityLogCubit(
      activityLogDataBuilder: sl<IActivityLogDataBuilder>(),
      activityLogFormManager: sl<ActivityLogFormManager>(),
      activityLogDataManager: sl<ActivityLogDataManager>(),
    ),
  );
}
