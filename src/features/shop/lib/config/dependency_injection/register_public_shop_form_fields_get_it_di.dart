import 'package:shop/data/enums/visibility.dart';

import 'package:shop/data/enums/seller_type.dart';

import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/public_shop_di_keys.dart';
import 'package:shop/applications/managers/public_shop_form_manager.dart';

import 'package:location_reader/location_reader.dart';

import 'package:shop/applications/managers/public_address_form_manager.dart';

import 'package:shop/applications/managers/contact_form_manager.dart';

import 'package:shop/applications/managers/sell_capabilities_form_manager.dart';

void registerPublicShopFormFieldsGetItDI() {
  // 🎯 PublicShop Form Field Cubits

  sl.registerFactory<List<ImageFieldCubit>>(
    () => <ImageFieldCubit>[],
    instanceName: PublicShopDIKeys.galleryFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: PublicShopDIKeys.logoUrlFieldCubit,
  );

  sl.registerFactory<ImageFieldCubit>(
    () => ImageFieldCubit(),
    instanceName: PublicShopDIKeys.bannerUrlFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.shopNameFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.ratingCountFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.deliveryChargeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.minimumOrderFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.ratingFieldCubit,
  );

  sl.registerFactory<LocationPickerCubit>(
    () => LocationPickerCubit(getCurrentLocation: sl()),
    instanceName: PublicShopDIKeys.locationPickerCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: PublicShopDIKeys.openingTimeFieldCubit,
  );

  sl.registerFactory<DateTimeCubit>(
    () => DateTimeCubit(),
    instanceName: PublicShopDIKeys.closingTimeFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<Visibility>>(
    () => EnumOptionCubit<Visibility>(),
    instanceName: PublicShopDIKeys.visibilityFieldCubit,
  );

  sl.registerFactory<EnumOptionCubit<SellerType>>(
    () => EnumOptionCubit<SellerType>(),
    instanceName: PublicShopDIKeys.sellerTypeFieldCubit,
  );

  sl.registerFactory<TextFieldCubit>(
    () => TextFieldCubit(
      validator: sl<RequiredFieldValidator>(),
    ),
    instanceName: PublicShopDIKeys.descriptionFieldCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PublicShopDIKeys.isOpenSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PublicShopDIKeys.isOnlineShopSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PublicShopDIKeys.isActiveSwitchCubit,
  );

  sl.registerFactory<SwitchCubit>(
    () => SwitchCubit(),
    instanceName: PublicShopDIKeys.isVerifiedSwitchCubit,
  );

  // 🛠 Managers
  // 📋 PublicShop Form Manager
  sl.registerLazySingleton<PublicShopFormManager>(
    () => PublicShopFormManager(
      galleryFieldCubit: sl<List<ImageFieldCubit>>(
          instanceName: PublicShopDIKeys.galleryFieldCubit),
      logoUrlFieldCubit:
          sl<ImageFieldCubit>(instanceName: PublicShopDIKeys.logoUrlFieldCubit),
      bannerUrlFieldCubit: sl<ImageFieldCubit>(
          instanceName: PublicShopDIKeys.bannerUrlFieldCubit),
      shopNameFieldCubit:
          sl<TextFieldCubit>(instanceName: PublicShopDIKeys.shopNameFieldCubit),
      ratingCountFieldCubit: sl<TextFieldCubit>(
          instanceName: PublicShopDIKeys.ratingCountFieldCubit),
      deliveryChargeFieldCubit: sl<TextFieldCubit>(
          instanceName: PublicShopDIKeys.deliveryChargeFieldCubit),
      minimumOrderFieldCubit: sl<TextFieldCubit>(
          instanceName: PublicShopDIKeys.minimumOrderFieldCubit),
      ratingFieldCubit:
          sl<TextFieldCubit>(instanceName: PublicShopDIKeys.ratingFieldCubit),
      locationPickerCubit: sl<LocationPickerCubit>(
          instanceName: PublicShopDIKeys.locationPickerCubit),
      openingTimeFieldCubit: sl<DateTimeCubit>(
          instanceName: PublicShopDIKeys.openingTimeFieldCubit),
      closingTimeFieldCubit: sl<DateTimeCubit>(
          instanceName: PublicShopDIKeys.closingTimeFieldCubit),
      addressFormManager: sl<PublicAddressFormManager>(),
      contactFormManager: sl<ContactFormManager>(),
      sellCapabilitiesFormManager: sl<SellCapabilitiesFormManager>(),
      visibilityFieldCubit: sl<EnumOptionCubit<Visibility>>(
        instanceName: PublicShopDIKeys.visibilityFieldCubit,
      ),
      sellerTypeFieldCubit: sl<EnumOptionCubit<SellerType>>(
        instanceName: PublicShopDIKeys.sellerTypeFieldCubit,
      ),
      descriptionFieldCubit: sl<TextFieldCubit>(
          instanceName: PublicShopDIKeys.descriptionFieldCubit),
      isOpenSwitchCubit:
          sl<SwitchCubit>(instanceName: PublicShopDIKeys.isOpenSwitchCubit),
      isOnlineShopSwitchCubit: sl<SwitchCubit>(
          instanceName: PublicShopDIKeys.isOnlineShopSwitchCubit),
      isActiveSwitchCubit:
          sl<SwitchCubit>(instanceName: PublicShopDIKeys.isActiveSwitchCubit),
      isVerifiedSwitchCubit:
          sl<SwitchCubit>(instanceName: PublicShopDIKeys.isVerifiedSwitchCubit),
    ),
  );
}
