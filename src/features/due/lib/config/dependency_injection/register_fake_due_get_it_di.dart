import 'package:due/view_models/save_due_list_cubit/save_due_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDueGetItDI() {
  /// ----------------- Due Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDueListCubit(
        shopSelectionCubit: sl(),
        customerSelectionCubit: sl(),
        dueDataManager: sl(),
      ));
}
