import 'package:unit/view_models/save_unit_list_cubit/save_unit_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeUnitGetItDI() {
  /// ----------------- Unit Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveUnitListCubit(
        measurementSelectionCubit: sl(),
        unitDataManager: sl(),
      ));
}
