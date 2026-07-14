import 'package:inventory_adjustment/view_models/save_inventory_adjustment_list_cubit/save_inventory_adjustment_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeInventoryAdjustmentGetItDI() {
  /// ----------------- InventoryAdjustment Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveInventoryAdjustmentListCubit(
        shopSelectionCubit: sl(),
        inventoryAdjustmentDataManager: sl(),
      ));
}
