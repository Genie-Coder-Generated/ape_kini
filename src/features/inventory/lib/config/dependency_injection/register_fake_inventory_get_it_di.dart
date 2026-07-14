import 'package:inventory/view_models/save_inventory_list_cubit/save_inventory_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeInventoryGetItDI() {
  /// ----------------- Inventory Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveInventoryListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        inventoryDataManager: sl(),
      ));
}
