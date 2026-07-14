import 'package:shift/view_models/save_shift_list_cubit/save_shift_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeShiftGetItDI() {
  /// ----------------- Shift Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveShiftListCubit(
        riderSelectionCubit: sl(),
        shiftDataManager: sl(),
      ));
}
