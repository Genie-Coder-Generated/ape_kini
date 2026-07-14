import 'package:product_revenue/view_models/save_product_revenue_list_cubit/save_product_revenue_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeProductRevenueGetItDI() {
  /// ----------------- ProductRevenue Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveProductRevenueListCubit(
        shopSelectionCubit: sl(),
        productSelectionCubit: sl(),
        productRevenueDataManager: sl(),
      ));
}
