import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:shop/applications/data/builders/i_builder/i_shop_data_builder.dart';
import 'package:shop/applications/data/models/shop_form_data.dart';
import 'package:shop/applications/managers/shop_data_manager.dart';
import 'package:shop/applications/managers/shop_form_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:shop/shop.dart';

part 'edit_shop_state.dart';

class EditShopCubit extends Cubit<EditShopState> {
  EditShopCubit({
    required this.shopFormManager,
    required this.shopDataManager,
    required this.shopDataBuilder,
  }) : super(const EditShopState());

  // ------- Field declarations -------
  final ShopFormManager shopFormManager;
  final ShopDataManager shopDataManager;
  final IShopDataBuilder shopDataBuilder;

  TextFieldCubit get contactPhoneFieldCubit =>
      shopFormManager.contactManager.phoneCubit;

  TextFieldCubit get contactEmailFieldCubit =>
      shopFormManager.contactManager.emailCubit;

  TextFieldCubit get contactWebsiteUrlFieldCubit =>
      shopFormManager.contactManager.websiteUrlCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      shopFormManager.addressManager.streetCubit;

  TextFieldCubit get addressCityFieldCubit =>
      shopFormManager.addressManager.cityCubit;

  TextFieldCubit get addressStateFieldCubit =>
      shopFormManager.addressManager.stateCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      shopFormManager.addressManager.areaCubit;

  TextFieldCubit get addressPostalCodeFieldCubit =>
      shopFormManager.addressManager.postalCodeCubit;

  TextFieldCubit get addressCountryFieldCubit =>
      shopFormManager.addressManager.countryCubit;

  LocationPickerCubit get addressLocationPickerCubit =>
      shopFormManager.addressManager.locationCubit;

  ImageFieldCubit get publicProfileLogoUrlFieldCubit =>
      shopFormManager.publicProfileManager.logoUrlCubit;

  TextFieldCubit get publicProfileShopNameFieldCubit =>
      shopFormManager.publicProfileManager.shopNameCubit;

  TextFieldCubit get publicProfileDescriptionFieldCubit =>
      shopFormManager.publicProfileManager.descriptionCubit;

  TextFieldCubit get publicProfileRatingFieldCubit =>
      shopFormManager.publicProfileManager.ratingCubit;

  TextFieldCubit get publicProfileRatingCountFieldCubit =>
      shopFormManager.publicProfileManager.ratingCountCubit;

  SwitchCubit get publicProfileIsOpenSwitchCubit =>
      shopFormManager.publicProfileManager.isOpenCubit;

  SwitchCubit get publicProfileIsOnlineShopSwitchCubit =>
      shopFormManager.publicProfileManager.isOnlineShopCubit;

  DateTimeCubit get publicProfileOpeningTimeFieldCubit =>
      shopFormManager.publicProfileManager.openingTimeCubit;

  DateTimeCubit get publicProfileClosingTimeFieldCubit =>
      shopFormManager.publicProfileManager.closingTimeCubit;

  SwitchCubit get publicProfileIsActiveSwitchCubit =>
      shopFormManager.publicProfileManager.isActiveCubit;

  EnumOptionCubit<Visibility> get publicProfileVisibilityNameFieldCubit =>
      shopFormManager.publicProfileManager.visibilityManager.nameCubit;

  TextFieldCubit get publicProfileDeliveryChargeFieldCubit =>
      shopFormManager.publicProfileManager.deliveryChargeCubit;

  TextFieldCubit get publicProfileMinimumOrderFieldCubit =>
      shopFormManager.publicProfileManager.minimumOrderCubit;

  LocationPickerCubit get publicProfileLocationPickerCubit =>
      shopFormManager.publicProfileManager.locationCubit;

  EnumOptionCubit<SellerType> get publicProfileSellerTypeNameFieldCubit =>
      shopFormManager.publicProfileManager.sellerTypeManager.nameCubit;

  ImageFieldCubit get publicProfileBannerUrlFieldCubit =>
      shopFormManager.publicProfileManager.bannerUrlCubit;

  List<ImageFieldCubit> get publicProfileGalleryFieldCubit =>
      shopFormManager.publicProfileManager.galleryCubit;

  SwitchCubit get publicProfileIsVerifiedSwitchCubit =>
      shopFormManager.publicProfileManager.isVerifiedCubit;

  TextFieldCubit get businessSettingsDeliveryChargeFieldCubit =>
      shopFormManager.businessSettingsManager.deliveryChargeCubit;

  TextFieldCubit get businessSettingsMinimumOrderFieldCubit =>
      shopFormManager.businessSettingsManager.minimumOrderCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    shopFormManager.clear();
    emit(const EditShopState());
  }

  void initialize(ShopEntity? shop) {
    final bool isUpdate = shop?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        shopId: shop?.id,
      ),
    );

    if (!isUpdate || shop == null) return;

    contactPhoneFieldCubit.onChanged(shop.contact?.phone);

    contactEmailFieldCubit.onChanged(shop.contact?.email);

    contactWebsiteUrlFieldCubit.onChanged(shop.contact?.websiteUrl);

    addressStreetFieldCubit.onChanged(shop.address?.street);

    addressCityFieldCubit.onChanged(shop.address?.city);

    addressStateFieldCubit.onChanged(shop.address?.state);

    addressAreaFieldCubit.onChanged(shop.address?.area);

    addressPostalCodeFieldCubit.onChanged(shop.address?.postalCode);

    addressCountryFieldCubit.onChanged(shop.address?.country);

    publicProfileShopNameFieldCubit.onChanged(shop.publicProfile?.shopName);

    publicProfileDescriptionFieldCubit
        .onChanged(shop.publicProfile?.description);

    publicProfileRatingFieldCubit
        .onChanged(shop.publicProfile?.rating?.toFormattedString());

    publicProfileRatingCountFieldCubit
        .onChanged(shop.publicProfile?.ratingCount.toString());

    publicProfileIsOpenSwitchCubit.toggle(value: shop.publicProfile?.isOpen);

    publicProfileIsOnlineShopSwitchCubit.toggle(
        value: shop.publicProfile?.isOnlineShop);

    publicProfileIsActiveSwitchCubit.toggle(
        value: shop.publicProfile?.isActive);

    publicProfileDeliveryChargeFieldCubit
        .onChanged(shop.publicProfile?.deliveryCharge?.toFormattedString());

    publicProfileMinimumOrderFieldCubit
        .onChanged(shop.publicProfile?.minimumOrder?.toFormattedString());

    publicProfileIsVerifiedSwitchCubit.toggle(
        value: shop.publicProfile?.isVerified);

    businessSettingsDeliveryChargeFieldCubit
        .onChanged(shop.businessSettings?.deliveryCharge?.toFormattedString());

    businessSettingsMinimumOrderFieldCubit
        .onChanged(shop.businessSettings?.minimumOrder?.toFormattedString());
  }

  // -------- Submit Shop Edit Form -------------
  void submitShopForm({String? shopId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        shopFormManager.validate(isCreating: shopId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Shop Form validation failed')));
      return;
    }

    submit(shopId: shopId);
  }

  // ----- Save / Update the Shop Entity -------
  Future<void> submit({String? shopId}) async {
    final ShopFormData? shopFormData = _buildShopFormData(shopId: shopId);

    if (shopFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid Shop Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (shopId == null) {
        shopId = await shopDataManager.saveShopInfo(shopFormData: shopFormData);
      } else {
        await shopDataManager.updateShopInfo(shopFormData: shopFormData);
      }

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ShopFormData? _buildShopFormData({String? shopId}) {
    final ShopEntity? shopEntity = shopFormManager.getShopEntity(
      shopId: shopId ?? state.shopId,
    );

    return shopDataBuilder.buildFormData(
      shopEntity: shopEntity,
    );
  }
}
