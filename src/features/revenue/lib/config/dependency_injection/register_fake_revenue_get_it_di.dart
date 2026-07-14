import 'package:revenue/view_models/save_revenue_list_cubit/save_revenue_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeRevenueGetItDI() {
  /// ----------------- Revenue Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveRevenueListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        revenueDataManager: sl(),
      ));
}
