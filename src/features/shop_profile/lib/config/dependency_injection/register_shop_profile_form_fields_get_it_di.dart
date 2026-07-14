import 'package:shop/data/enums/seller_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop_profile/constants/shop_profile_di_keys.dart';
import 'package:shop_profile/applications/managers/shop_profile_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

void registerShopProfileFormFieldsGetItDI() {
  // 🎯 ShopProfile Form Field Cubits

  sl.registerFactory<List<ImageFieldCubit>>(
    () => <ImageFieldCubit>[],
    instanceName: ShopProfileDIKeys.galleryFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ShopProfileDIKeys.logoUrlFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: ShopProfileDIKeys.coverImageFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.shopNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.ratingCountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.deliveryChargeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.minimumOrderFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ShopProfileDIKeys.isOpenSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: ShopProfileDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<EnumOptionCubit<SellerType>>(
    () => EnumOptionCubit<SellerType>(),
    instanceName: ShopProfileDIKeys.sellerTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: ShopProfileDIKeys.descriptionFieldCubit,
  );

  // 🛠 Managers
  // 📋 ShopProfile Form Manager
  sl.registerLazySingleton<ShopProfileFormManager>(
    () => ShopProfileFormManager(
      galleryFieldCubit: sl<List<ImageFieldCubit>>(
          instanceName: ShopProfileDIKeys.galleryFieldCubit),
      logoUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: ShopProfileDIKeys.logoUrlFieldCubit),
      coverImageFieldCubit: sl<ImageFieldCubit>(
          instanceName: ShopProfileDIKeys.coverImageFieldCubit),
      shopNameFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopProfileDIKeys.shopNameFieldCubit),
      ratingCountFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopProfileDIKeys.ratingCountFieldCubit),
      deliveryChargeFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopProfileDIKeys.deliveryChargeFieldCubit),
      minimumOrderFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopProfileDIKeys.minimumOrderFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: ShopProfileDIKeys.ratingFieldCubit),
      isOpenSwitchCubit:
          sl<SwitchCubit>(instanceName: ShopProfileDIKeys.isOpenSwitchCubit),
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: ShopProfileDIKeys.isActiveSwitchCubit),
      addressFormManager: sl<AddressFormManager>(),
      sellerTypeFieldCubit: sl<EnumOptionCubit<SellerType>>(
        instanceName: ShopProfileDIKeys.sellerTypeFieldCubit,
      ),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: ShopProfileDIKeys.descriptionFieldCubit),
    ),
  );
}
