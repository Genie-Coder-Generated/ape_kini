import 'package:delivery_address/view_models/save_delivery_address_list_cubit/save_delivery_address_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeDeliveryAddressGetItDI() {
  /// ----------------- DeliveryAddress Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveDeliveryAddressListCubit(
        deliveryAddressDataManager: sl(),
      ));
}
