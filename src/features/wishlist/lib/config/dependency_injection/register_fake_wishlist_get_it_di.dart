import 'package:wishlist/view_models/save_wishlist_list_cubit/save_wishlist_list_cubit.dart';
import 'package:get_it_di_global_variable/get_it_di.dart';

void registerFakeWishlistGetItDI() {
  /// ----------------- Wishlist Mock Data ------------------

  // View Models
  sl.registerFactory(() => SaveWishlistListCubit(
        wishlistDataManager: sl(),
      ));
}
