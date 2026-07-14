import 'package:cash/view_models/save_cash_list_cubit/save_cash_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeCashGetItDI() {
  /// ----------------- Cash Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveCashListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        cashDataManager: sl(),
      ));
}
