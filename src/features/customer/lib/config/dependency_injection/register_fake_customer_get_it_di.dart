import 'package:customer/view_models/save_customer_list_cubit/save_customer_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeCustomerGetItDI() {
  /// ----------------- Customer Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveCustomerListCubit(
        shopSelectionCubit: sl(),
        customerDataManager: sl(),
      ));
}
