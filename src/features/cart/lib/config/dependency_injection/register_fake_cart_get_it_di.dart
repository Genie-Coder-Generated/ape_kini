import 'package:cart/view_models/save_cart_list_cubit/save_cart_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeCartGetItDI() {
  /// ----------------- Cart Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveCartListCubit(
        cartDataManager: sl(),
      ));
}
