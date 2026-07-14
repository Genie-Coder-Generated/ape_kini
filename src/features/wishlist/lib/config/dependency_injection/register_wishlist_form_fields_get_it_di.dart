import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:wishlist/constants/wishlist_di_keys.dart';
import 'package:wishlist/applications/managers/wishlist_form_manager.dart';

void registerWishlistFormFieldsGetItDI() {
  // 🎯 Wishlist Form Field Cubits

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WishlistDIKeys.priceFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<WishlistType>>(
    () => EnumOptionCubit<WishlistType>(),
    instanceName: WishlistDIKeys.wishlistTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 Wishlist Form Manager
  sl.registerLazySingleton<WishlistFormManager>(
    () => WishlistFormManager(
      priceFieldCubit:
          sl<TextFieldCubit>(instanceName: WishlistDIKeys.priceFieldCubit),
      wishlistTypeFieldCubit: sl<EnumOptionCubit<WishlistType>>(
        instanceName: WishlistDIKeys.wishlistTypeFieldCubit,
      ),
    ),
  );
}
