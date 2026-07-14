import 'package:activity_log/view_models/save_activity_log_list_cubit/save_activity_log_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeActivityLogGetItDI() {
  /// ----------------- ActivityLog Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveActivityLogListCubit(
        activityLogDataManager: sl(),
      ));
}
