import 'package:delivery_item/view_models/save_delivery_item_list_cubit/save_delivery_item_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDeliveryItemGetItDI() {
  /// ----------------- DeliveryItem Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDeliveryItemListCubit(
        shopSelectionCubit: sl(),
        branchSelectionCubit: sl(),
        deliverySelectionCubit: sl(),
        deliveryItemDataManager: sl(),
      ));
}
