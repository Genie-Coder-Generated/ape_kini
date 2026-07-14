import 'package:shop/domain/entities/shop_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:shop/applications/managers/contact_form_manager.dart';

import 'package:common/domain/entities/address_entity.dart';

import 'package:common/applications/managers/address_form_manager.dart';

import 'package:shop/domain/entities/public_shop_entity.dart';

import 'package:shop/applications/managers/public_shop_form_manager.dart';

import 'package:shop/domain/entities/business_settings_entity.dart';

import 'package:shop/applications/managers/business_settings_form_manager.dart';

import 'package:shop/domain/entities/system_status_entity.dart';

import 'package:subscription/domain/entities/current_subscription_entity.dart';

import 'package:subscription/domain/entities/access_control_entity.dart';

import 'package:subscription/applications/managers/access_control_form_manager.dart';

import 'package:shop/domain/entities/shop_metrics_entity.dart';

class ShopFormManager {
  ShopFormManager({
    required this.contactFormManager,
    required this.addressFormManager,
    required this.publicProfileFormManager,
    required this.businessSettingsFormManager,
    required this.accessControlFormManager,
  });

  // ------- Declare Fields -------

  final ContactFormManager contactFormManager;

  final AddressFormManager addressFormManager;

  final PublicShopFormManager publicProfileFormManager;

  final BusinessSettingsFormManager businessSettingsFormManager;

  final AccessControlFormManager accessControlFormManager;

  // ------- Getters -------

  ContactFormManager get contactManager => contactFormManager;

  AddressFormManager get addressManager => addressFormManager;

  PublicShopFormManager get publicProfileManager => publicProfileFormManager;

  BusinessSettingsFormManager get businessSettingsManager =>
      businessSettingsFormManager;

  AccessControlFormManager get accessControlManager => accessControlFormManager;

  // ------- Value getters -------

  ContactEntity? get contact => contactFormManager.getContactEntity();

  AddressEntity? get address => addressFormManager.getAddressEntity();

  PublicShopEntity? get publicProfile =>
      publicProfileFormManager.getPublicShopEntity();

  BusinessSettingsEntity? get businessSettings =>
      businessSettingsFormManager.getBusinessSettingsEntity();

  AccessControlEntity? get accessControl =>
      accessControlFormManager.getAccessControlEntity();

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      contactFormManager.validate(isCreating: isCreating),
      addressFormManager.validate(isCreating: isCreating),
      publicProfileFormManager.validate(isCreating: isCreating),
      businessSettingsFormManager.validate(isCreating: isCreating),
      accessControlFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == null || error == true);
  }

  // ------- Clear all -------
  void clear() {
    contactFormManager.clear();

    addressFormManager.clear();

    publicProfileFormManager.clear();

    businessSettingsFormManager.clear();

    accessControlFormManager.clear();

    debugPrint('ShopFormManager | clear |');
  }

  /// ------- Get ShopEntity from form -------
  ShopEntity? getShopEntity({
    String? shopId,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return ShopEntity(
      id: shopId,
      createdAt: isCreating ? DateTime.now() : null,
      updatedAt: DateTime.now(),
      contact: contact,
      address: address,
      publicProfile: publicProfile,
      businessSettings: businessSettings,
      accessControl: accessControl,
    );
  }
}
