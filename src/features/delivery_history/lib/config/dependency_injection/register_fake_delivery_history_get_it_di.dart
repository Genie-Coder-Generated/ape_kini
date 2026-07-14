import 'package:delivery_history/view_models/save_delivery_history_list_cubit/save_delivery_history_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDeliveryHistoryGetItDI() {
  /// ----------------- DeliveryHistory Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDeliveryHistoryListCubit(
        riderSelectionCubit: sl(),
        deliveryHistoryDataManager: sl(),
      ));
}
