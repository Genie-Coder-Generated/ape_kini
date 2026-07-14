import 'package:shop/data/enums/visibility.dart';

import 'package:shop/data/enums/seller_type.dart';

import 'package:shop/domain/entities/public_shop_entity.dart';
import 'package:reusable_editor/reusable_editor.dart';
import 'package:flutter/foundation.dart';

import 'package:shop_category/domain/entities/shop_category_entity.dart';

import 'package:shop/domain/entities/public_address_entity.dart';

import 'package:shop/applications/managers/public_address_form_manager.dart';

import 'package:shop/domain/entities/contact_entity.dart';

import 'package:shop/applications/managers/contact_form_manager.dart';

import 'package:shop/domain/entities/sell_capabilities_entity.dart';

import 'package:shop/applications/managers/sell_capabilities_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:location_reader/location_reader.dart';

import 'package:cross_file/cross_file.dart';

class PublicShopFormManager {
  PublicShopFormManager({
    required this.galleryFieldCubit,
    required this.logoUrlFieldCubit,
    required this.bannerUrlFieldCubit,
    required this.shopNameFieldCubit,
    required this.ratingCountFieldCubit,
    required this.deliveryChargeFieldCubit,
    required this.minimumOrderFieldCubit,
    required this.ratingFieldCubit,
    required this.locationPickerCubit,
    required this.openingTimeFieldCubit,
    required this.closingTimeFieldCubit,
    required this.addressFormManager,
    required this.contactFormManager,
    required this.sellCapabilitiesFormManager,
    required this.visibilityFieldCubit,
    required this.sellerTypeFieldCubit,
    required this.descriptionFieldCubit,
    required this.isOpenSwitchCubit,
    required this.isOnlineShopSwitchCubit,
    required this.isActiveSwitchCubit,
    required this.isVerifiedSwitchCubit,
  });

  // ------- Declare Fields -------

  final List<ImageFieldCubit> galleryFieldCubit;

  final ImageFieldCubit logoUrlFieldCubit;

  final ImageFieldCubit bannerUrlFieldCubit;

  final TextFieldCubit shopNameFieldCubit;

  final TextFieldCubit ratingCountFieldCubit;

  final TextFieldCubit deliveryChargeFieldCubit;

  final TextFieldCubit minimumOrderFieldCubit;

  final TextFieldCubit ratingFieldCubit;

  final LocationPickerCubit locationPickerCubit;

  final DateTimeCubit openingTimeFieldCubit;

  final DateTimeCubit closingTimeFieldCubit;

  final PublicAddressFormManager addressFormManager;

  final ContactFormManager contactFormManager;

  final SellCapabilitiesFormManager sellCapabilitiesFormManager;

  final EnumOptionCubit<Visibility> visibilityFieldCubit;

  final EnumOptionCubit<SellerType> sellerTypeFieldCubit;

  final TextFieldCubit descriptionFieldCubit;

  final SwitchCubit isOpenSwitchCubit;

  final SwitchCubit isOnlineShopSwitchCubit;

  final SwitchCubit isActiveSwitchCubit;

  final SwitchCubit isVerifiedSwitchCubit;

  // ------- Getters -------

  List<ImageFieldCubit> get galleryCubit => galleryFieldCubit;

  ImageFieldCubit get logoUrlCubit => logoUrlFieldCubit;

  ImageFieldCubit get bannerUrlCubit => bannerUrlFieldCubit;

  TextFieldCubit get shopNameCubit => shopNameFieldCubit;

  TextFieldCubit get ratingCountCubit => ratingCountFieldCubit;

  TextFieldCubit get deliveryChargeCubit => deliveryChargeFieldCubit;

  TextFieldCubit get minimumOrderCubit => minimumOrderFieldCubit;

  TextFieldCubit get ratingCubit => ratingFieldCubit;

  LocationPickerCubit get locationCubit => locationPickerCubit;

  DateTimeCubit get openingTimeCubit => openingTimeFieldCubit;

  DateTimeCubit get closingTimeCubit => closingTimeFieldCubit;

  PublicAddressFormManager get addressManager => addressFormManager;

  ContactFormManager get contactManager => contactFormManager;

  SellCapabilitiesFormManager get sellCapabilitiesManager =>
      sellCapabilitiesFormManager;

  EnumOptionCubit<Visibility> get visibilityCubit => visibilityFieldCubit;

  EnumOptionCubit<SellerType> get sellerTypeCubit => sellerTypeFieldCubit;

  TextFieldCubit get descriptionCubit => descriptionFieldCubit;

  SwitchCubit get isOpenCubit => isOpenSwitchCubit;

  SwitchCubit get isOnlineShopCubit => isOnlineShopSwitchCubit;

  SwitchCubit get isActiveCubit => isActiveSwitchCubit;

  SwitchCubit get isVerifiedCubit => isVerifiedSwitchCubit;

  // ------- Value getters -------

  List<String>? get gallery => galleryFieldCubit
      .map((cubit) => cubit.state.imageUrl)
      .whereType<String>()
      .toList();
  List<XFile>? get galleryPickedFiles => galleryFieldCubit
      .map((cubit) => cubit.state.pickedFile)
      .whereType<XFile>()
      .toList();

  String? get logoUrl => logoUrlFieldCubit.state.imageUrl;
  XFile? get logoUrlPickedFile => logoUrlFieldCubit.state.pickedFile;

  String? get bannerUrl => bannerUrlFieldCubit.state.imageUrl;
  XFile? get bannerUrlPickedFile => bannerUrlFieldCubit.state.pickedFile;

  String? get shopName => shopNameFieldCubit.state.value;

  int? get ratingCount => ratingCountFieldCubit.state.value?.toInt();

  double? get deliveryCharge =>
      deliveryChargeFieldCubit.state.value?.toDouble();

  double? get minimumOrder => minimumOrderFieldCubit.state.value?.toDouble();

  double? get rating => ratingFieldCubit.state.value?.toDouble();

  LocationEntity? get location => locationPickerCubit.state.locationEntity;

  DateTime? get openingTime => openingTimeFieldCubit.state.value;

  DateTime? get closingTime => closingTimeFieldCubit.state.value;

  PublicAddressEntity? get address =>
      addressFormManager.getPublicAddressEntity();

  ContactEntity? get contact => contactFormManager.getContactEntity();

  SellCapabilitiesEntity? get sellCapabilities =>
      sellCapabilitiesFormManager.getSellCapabilitiesEntity();

  Visibility? get visibility => visibilityFieldCubit.state.selectedOption?.type;

  SellerType? get sellerType => sellerTypeFieldCubit.state.selectedOption?.type;

  String? get description => descriptionFieldCubit.state.value;

  bool? get isOpen => isOpenSwitchCubit.state.value;

  bool? get isOnlineShop => isOnlineShopSwitchCubit.state.value;

  bool? get isActive => isActiveSwitchCubit.state.value;

  bool? get isVerified => isVerifiedSwitchCubit.state.value;

  /// Validate fields
  /// isCreating = true → validate all fields
  /// isCreating = false → validate only dirty fields
  bool validate({required bool isCreating}) {
    final errors = [
      addressFormManager.validate(isCreating: isCreating),
      contactFormManager.validate(isCreating: isCreating),
      sellCapabilitiesFormManager.validate(isCreating: isCreating),
    ];

    return errors.every((error) => error == true);
  }

  // ------- Clear all -------
  void clear() {
    for (final cubit in galleryFieldCubit) {
      cubit.clear();
    }

    logoUrlFieldCubit.clear();

    bannerUrlFieldCubit.clear();

    shopNameFieldCubit.clear();

    ratingCountFieldCubit.clear();

    deliveryChargeFieldCubit.clear();

    minimumOrderFieldCubit.clear();

    ratingFieldCubit.clear();

    locationPickerCubit.clear();

    openingTimeFieldCubit.clear();

    closingTimeFieldCubit.clear();

    addressFormManager.clear();

    contactFormManager.clear();

    sellCapabilitiesFormManager.clear();

    visibilityFieldCubit.unSelectOption();

    sellerTypeFieldCubit.unSelectOption();

    descriptionFieldCubit.clear();

    isOpenSwitchCubit.clear();

    isOnlineShopSwitchCubit.clear();

    isActiveSwitchCubit.clear();

    isVerifiedSwitchCubit.clear();

    debugPrint('PublicShopFormManager | clear |'
        '\n galleryPickedFiles count: ${galleryPickedFiles?.length ?? 0}'
        '\n logoUrlPickedFile: ${logoUrlFieldCubit.state.pickedFile?.path}'
        '\n bannerUrlPickedFile: ${bannerUrlFieldCubit.state.pickedFile?.path}'
        '\n shopName: ${shopNameFieldCubit.state.value}'
        '\n ratingCount: ${ratingCountFieldCubit.state.value}'
        '\n deliveryCharge: ${deliveryChargeFieldCubit.state.value}'
        '\n minimumOrder: ${minimumOrderFieldCubit.state.value}'
        '\n rating: ${ratingFieldCubit.state.value}'
        '\n openingTime: ${openingTimeFieldCubit.state.value}'
        '\n closingTime: ${closingTimeFieldCubit.state.value}'
        '\n visibility: ${visibilityFieldCubit.state.selectedOption?.type?.name}'
        '\n sellerType: ${sellerTypeFieldCubit.state.selectedOption?.type?.name}'
        '\n description: ${descriptionFieldCubit.state.value}'
        '\n isOpen: ${isOpenSwitchCubit.state.value}'
        '\n isOnlineShop: ${isOnlineShopSwitchCubit.state.value}'
        '\n isActive: ${isActiveSwitchCubit.state.value}'
        '\n isVerified: ${isVerifiedSwitchCubit.state.value}');
  }

  /// ------- Get PublicShopEntity from form -------
  PublicShopEntity? getPublicShopEntity({
    String? shopId,
    ShopCategoryEntity? shopCategory,
  }) {
    // Validation is only required if creating a new shop
    final bool isCreating = shopId == null;

    if (!validate(isCreating: isCreating)) return null;

    return PublicShopEntity(
      gallery: gallery,
      shopId: shopId,
      logoUrl: logoUrl,
      bannerUrl: bannerUrl,
      shopName: shopName,
      ratingCount: ratingCount,
      deliveryCharge: deliveryCharge,
      minimumOrder: minimumOrder,
      rating: rating,
      location: location,
      openingTime: openingTime,
      closingTime: closingTime,
      shopCategory: shopCategory,
      address: address,
      contact: contact,
      sellCapabilities: sellCapabilities,
      visibility: visibility,
      sellerType: sellerType,
      description: description,
      isOpen: isOpen,
      isOnlineShop: isOnlineShop,
      isActive: isActive,
      isVerified: isVerified,
    );
  }
}
