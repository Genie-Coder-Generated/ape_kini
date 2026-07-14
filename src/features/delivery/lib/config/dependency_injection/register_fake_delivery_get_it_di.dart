import 'package:delivery/view_models/save_delivery_list_cubit/save_delivery_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDeliveryGetItDI() {
  /// ----------------- Delivery Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDeliveryListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        deliveryDataManager: sl(),
      ));
}
