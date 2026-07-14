import 'package:order_item/view_models/save_order_item_list_cubit/save_order_item_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeOrderItemGetItDI() {
  /// ----------------- OrderItem Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveOrderItemListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        orderSelectionCubit: sl(),
        orderItemDataManager: sl(),
      ));
}
