import 'package:shop/data/enums/seller_type.dart';

import 'package:flutter/material.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:navigation_without_context/navigation_without_context.dart';
import 'package:shop_profile/applications/data/builders/i_builder/i_shop_profile_data_builder.dart';
import 'package:shop_profile/applications/data/models/shop_profile_form_data.dart';
import 'package:shop_profile/applications/managers/shop_profile_data_manager.dart';
import 'package:shop_profile/applications/managers/shop_profile_form_manager.dart';

import 'package:data_parser/data_parser.dart';

import 'package:shop_profile/applications/managers/shop_profile_image_state_manager.dart';

import 'package:reusable_editor/reusable_editor.dart';
import 'package:submission_state/submission_state.dart';
import 'package:shop_profile/shop_profile.dart';

part 'edit_shop_profile_state.dart';

class EditShopProfileCubit extends Cubit<EditShopProfileState> {
  EditShopProfileCubit({
    required this.shopProfileFormManager,
    required this.shopProfileDataManager,
    required this.shopProfileDataBuilder,
    required this.shopProfileImageStateManager,
  }) : super(const EditShopProfileState());

  // ------- Field declarations -------
  final ShopProfileFormManager shopProfileFormManager;
  final ShopProfileDataManager shopProfileDataManager;
  final IShopProfileDataBuilder shopProfileDataBuilder;

  final ShopProfileImageStateManager shopProfileImageStateManager;

  List<ImageFieldCubit> get galleryFieldCubit =>
      shopProfileFormManager.galleryCubit;

  ImageFieldCubit get logoUrlFieldCubit => shopProfileFormManager.logoUrlCubit;

  ImageFieldCubit get coverImageFieldCubit =>
      shopProfileFormManager.coverImageCubit;

  TextFieldCubit get shopNameFieldCubit => shopProfileFormManager.shopNameCubit;

  TextFieldCubit get ratingCountFieldCubit =>
      shopProfileFormManager.ratingCountCubit;

  TextFieldCubit get deliveryChargeFieldCubit =>
      shopProfileFormManager.deliveryChargeCubit;

  TextFieldCubit get minimumOrderFieldCubit =>
      shopProfileFormManager.minimumOrderCubit;

  TextFieldCubit get ratingFieldCubit => shopProfileFormManager.ratingCubit;

  SwitchCubit get isOpenSwitchCubit => shopProfileFormManager.isOpenCubit;

  SwitchCubit get isActiveSwitchCubit => shopProfileFormManager.isActiveCubit;

  TextFieldCubit get shopCategoryIdFieldCubit =>
      shopProfileFormManager.shopCategoryManager.idCubit;

  TextFieldCubit get shopCategoryNameFieldCubit =>
      shopProfileFormManager.shopCategoryManager.nameCubit;

  TextFieldCubit get shopCategoryImgUrlFieldCubit =>
      shopProfileFormManager.shopCategoryManager.imgUrlCubit;

  EnumOptionCubit<BusinessType> get shopCategoryBusinessTypeNameFieldCubit =>
      shopProfileFormManager.shopCategoryManager.businessTypeManager.nameCubit;

  TextFieldCubit get addressStreetFieldCubit =>
      shopProfileFormManager.addressManager.streetCubit;

  TextFieldCubit get addressCityFieldCubit =>
      shopProfileFormManager.addressManager.cityCubit;

  TextFieldCubit get addressStateFieldCubit =>
      shopProfileFormManager.addressManager.stateCubit;

  TextFieldCubit get addressAreaFieldCubit =>
      shopProfileFormManager.addressManager.areaCubit;

  TextFieldCubit get addressPostalCodeFieldCubit =>
      shopProfileFormManager.addressManager.postalCodeCubit;

  TextFieldCubit get addressCountryFieldCubit =>
      shopProfileFormManager.addressManager.countryCubit;

  LocationPickerCubit get addressLocationPickerCubit =>
      shopProfileFormManager.addressManager.locationCubit;

  EnumOptionCubit<SellerType> get sellerTypeNameFieldCubit =>
      shopProfileFormManager.sellerTypeManager.nameCubit;

  TextFieldCubit get descriptionFieldCubit =>
      shopProfileFormManager.descriptionCubit;

  final GlobalKey<FormState> formKey = GlobalKey<FormState>();

  void clear() {
    shopProfileFormManager.clear();
    emit(const EditShopProfileState());
  }

  void initialize(ShopProfileEntity? shopProfile) {
    final bool isUpdate = shopProfile?.id != null;

    emit(
      state.copyWith(
        isUpdate: isUpdate,
        shopProfileId: shopProfile?.id,
      ),
    );

    if (!isUpdate || shopProfile == null) return;

    shopNameFieldCubit.onChanged(shopProfile.shopName);

    ratingCountFieldCubit.onChanged(shopProfile.ratingCount.toString());

    deliveryChargeFieldCubit
        .onChanged(shopProfile.deliveryCharge?.toFormattedString());

    minimumOrderFieldCubit
        .onChanged(shopProfile.minimumOrder?.toFormattedString());

    ratingFieldCubit.onChanged(shopProfile.rating?.toFormattedString());

    isOpenSwitchCubit.toggle(value: shopProfile.isOpen);

    isActiveSwitchCubit.toggle(value: shopProfile.isActive);

    shopCategoryIdFieldCubit.onChanged(shopProfile.shopCategory?.id);

    shopCategoryNameFieldCubit.onChanged(shopProfile.shopCategory?.name);

    shopCategoryImgUrlFieldCubit.onChanged(shopProfile.shopCategory?.imgUrl);

    addressStreetFieldCubit.onChanged(shopProfile.address?.street);

    addressCityFieldCubit.onChanged(shopProfile.address?.city);

    addressStateFieldCubit.onChanged(shopProfile.address?.state);

    addressAreaFieldCubit.onChanged(shopProfile.address?.area);

    addressPostalCodeFieldCubit.onChanged(shopProfile.address?.postalCode);

    addressCountryFieldCubit.onChanged(shopProfile.address?.country);

    descriptionFieldCubit.onChanged(shopProfile.description);
  }

  // -------- Submit ShopProfile Edit Form -------------
  void submitShopProfileForm({String? shopProfileId}) {
    final isValidForm = (formKey.currentState?.validate() ?? false) &&
        shopProfileFormManager.validate(isCreating: shopProfileId == null);

    if (!isValidForm) {
      emit(state.copyWith(
          formStatus:
              const SubmissionFailed('ShopProfile Form validation failed')));
      return;
    }

    submit(shopProfileId: shopProfileId);
  }

  // ----- Save / Update the ShopProfile Entity -------
  Future<void> submit({String? shopProfileId}) async {
    final ShopProfileFormData? shopProfileFormData =
        _buildShopProfileFormData(shopProfileId: shopProfileId);

    if (shopProfileFormData == null) {
      emit(state.copyWith(
          formStatus: const SubmissionFailed('Invalid ShopProfile Form Data')));
      return;
    }

    emit(state.copyWith(formStatus: FormSubmitting()));

    try {
      if (shopProfileId == null) {
        shopProfileId = await shopProfileDataManager.saveShopProfileInfo(
            shopProfileFormData: shopProfileFormData);
      } else {
        await shopProfileDataManager.updateShopProfileInfo(
            shopProfileFormData: shopProfileFormData);
      }

      await shopProfileImageStateManager.uploadImage(
        shopProfileId: shopProfileId,
        pickedFile: shopProfileFormManager.logoUrlPickedFile,
        cubit: logoUrlFieldCubit,
      );

      await shopProfileImageStateManager.uploadImage(
        shopProfileId: shopProfileId,
        pickedFile: shopProfileFormManager.coverImagePickedFile,
        cubit: coverImageFieldCubit,
      );

      await shopProfileImageStateManager.uploadListImage(
        shopProfileId: shopProfileId,
        pickedFiles: shopProfileFormManager.galleryPickedFiles,
        cubits: galleryFieldCubit,
      );

      emit(state.copyWith(formStatus: SubmissionSuccess()));

      //// back from the form screen
      // navigator.goBack();
    } catch (e) {
      emit(state.copyWith(formStatus: SubmissionFailed(e.toString())));
    }
  }

  ShopProfileFormData? _buildShopProfileFormData({String? shopProfileId}) {
    final ShopProfileEntity? shopProfileEntity =
        shopProfileFormManager.getShopProfileEntity(
      shopProfileId: shopProfileId ?? state.shopProfileId,
    );

    return shopProfileDataBuilder.buildFormData(
      shopProfileEntity: shopProfileEntity,
    );
  }
}
