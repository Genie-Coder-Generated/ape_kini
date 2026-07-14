import 'package:get_it_di_global_variable/get_it_di.dart';
import 'package:i_validator/i_validator.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:shop/constants/shop_di_keys.dart';
import 'package:shop/applications/managers/shop_form_manager.dart';

import 'package:shop/applications/managers/contact_form_manager.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:shop/applications/managers/public_shop_form_manager.dart';

import 'package:shop/applications/managers/business_settings_form_manager.dart';

import 'package:subscription/applications/managers/access_control_form_manager.dart';

void registerShopFormFieldsGetItDI() {
  // 🎯 Shop Form Field Cubits

  // 🛠 Managers
  // 📋 Shop Form Manager
  sl.registerLazySingleton<ShopFormManager>(
    () => ShopFormManager(
      contactFormManager: sl<ContactFormManager>(),
      addressFormManager: sl<AddressFormManager>(),
      publicProfileFormManager: sl<PublicShopFormManager>(),
      businessSettingsFormManager: sl<BusinessSettingsFormManager>(),
      accessControlFormManager: sl<AccessControlFormManager>(),
    ),
  );
}
