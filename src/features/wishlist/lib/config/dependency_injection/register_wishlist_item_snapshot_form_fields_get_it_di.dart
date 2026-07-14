import 'package:wishlist/data/enums/wishlist_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:wishlist/constants/wishlist_item_snapshot_di_keys.dart';
import 'package:wishlist/applications/managers/wishlist_item_snapshot_form_manager.dart';

void registerWishlistItemSnapshotFormFieldsGetItDI() {
  // 🎯 WishlistItemSnapshot Form Field Cubits

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: WishlistItemSnapshotDIKeys.imgUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WishlistItemSnapshotDIKeys.nameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: WishlistItemSnapshotDIKeys.priceFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<WishlistType>>(
    () => EnumOptionCubit<WishlistType>(),
    instanceName: WishlistItemSnapshotDIKeys.itemTypeFieldCubit,
  );

  // 🛠 Managers
  // 📋 WishlistItemSnapshot Form Manager
  sl.registerLazySingleton<WishlistItemSnapshotFormManager>(
    () => WishlistItemSnapshotFormManager(
      imgUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: WishlistItemSnapshotDIKeys.imgUrlFieldCubit),
      nameFieldCubit: sl<TextFieldCubit>(
          instanceName: WishlistItemSnapshotDIKeys.nameFieldCubit),
      priceFieldCubit: sl<TextFieldCubit>(
          instanceName: WishlistItemSnapshotDIKeys.priceFieldCubit),
      itemTypeFieldCubit: sl<EnumOptionCubit<WishlistType>>(
        instanceName: WishlistItemSnapshotDIKeys.itemTypeFieldCubit,
      ),
    ),
  );
}
