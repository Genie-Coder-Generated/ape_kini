import 'package:staff/view_models/save_staff_list_cubit/save_staff_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeStaffGetItDI() {
  /// ----------------- Staff Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveStaffListCubit(
        shopSelectionCubit: sl(),
        staffDataManager: sl(),
      ));
}
