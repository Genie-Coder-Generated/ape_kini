import 'package:earning/view_models/save_earning_list_cubit/save_earning_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeEarningGetItDI() {
  /// ----------------- Earning Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveEarningListCubit(
        riderSelectionCubit: sl(),
        earningDataManager: sl(),
      ));
}
