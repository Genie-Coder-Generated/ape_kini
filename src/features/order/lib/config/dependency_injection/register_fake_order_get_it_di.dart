import 'package:order/view_models/save_order_list_cubit/save_order_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeOrderGetItDI() {
  /// ----------------- Order Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveOrderListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        orderDataManager: sl(),
      ));
}
