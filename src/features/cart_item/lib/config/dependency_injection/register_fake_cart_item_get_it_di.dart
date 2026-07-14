import 'package:cart_item/view_models/save_cart_item_list_cubit/save_cart_item_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeCartItemGetItDI() {
  /// ----------------- CartItem Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveCartItemListCubit(
        shopSelectionCubit: sl(),
        cartItemDataManager: sl(),
      ));
}
