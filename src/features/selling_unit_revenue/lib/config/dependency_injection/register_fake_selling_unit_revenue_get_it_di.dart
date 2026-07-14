import 'package:selling_unit_revenue/view_models/save_selling_unit_revenue_list_cubit/save_selling_unit_revenue_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeSellingUnitRevenueGetItDI() {
  /// ----------------- SellingUnitRevenue Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveSellingUnitRevenueListCubit(
        shopSelectionCubit: sl(),
        productSelectionCubit: sl(),
        sellingUnitRevenueDataManager: sl(),
      ));
}
