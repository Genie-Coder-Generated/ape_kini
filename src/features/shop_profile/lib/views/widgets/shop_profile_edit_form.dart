import 'package:flutter/material.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';
import 'shop_profile_text_field.dart';
import 'shop_profile_form_submit_button.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shop_profile/views/widgets/shop_profile_image_picker.dart';

import 'package:shop_profile/views/widgets/shop_profile_multi_image_picker.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ShopProfileEditForm extends StatelessWidget {
  const ShopProfileEditForm({super.key, this.shopProfile});

  final ShopProfileEntity? shopProfile;

  @override
  Widget build(BuildContext context) {
    final editShopProfileCubit = context.read<EditShopProfileCubit>();
    final formKey = editShopProfileCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditShopProfileCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editShopProfileCubit.state.isUpdate || shopProfile?.id != null
                  ? ShopProfileTxtConst.updateShopProfile
                  : ShopProfileTxtConst.newShopProfile,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ShopProfile Gallery List Picker -------
            ShopProfileMultiImagePicker(
              imgUrls: shopProfile?.gallery,
              cubits: context.read<EditShopProfileCubit>().galleryFieldCubit,
            ),

            // ----- ShopProfile Logo Url Picker -------
            ShopProfileImagePicker(
              imgUrl: shopProfile?.logoUrl,
              onChanged: context
                  .read<EditShopProfileCubit>()
                  .logoUrlFieldCubit
                  .selectImage,
            ),

            // ----- ShopProfile Cover Image Picker -------
            ShopProfileImagePicker(
              imgUrl: shopProfile?.coverImage,
              onChanged: context
                  .read<EditShopProfileCubit>()
                  .coverImageFieldCubit
                  .selectImage,
            ),

            // ----- ShopProfile Shop Name input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileShopName,
              hintText: ShopProfileTxtConst.enterShopProfileShopName,
              fieldCubit: editShopProfileCubit.shopNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- ShopProfile Rating Count input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileRatingCount,
              hintText: ShopProfileTxtConst.enterShopProfileRatingCount,
              fieldCubit: editShopProfileCubit.ratingCountFieldCubit,
            ),

            // ----- ShopProfile Delivery Charge input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileDeliveryCharge,
              hintText: ShopProfileTxtConst.enterShopProfileDeliveryCharge,
              fieldCubit: editShopProfileCubit.deliveryChargeFieldCubit,
            ),

            // ----- ShopProfile Minimum Order input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileMinimumOrder,
              hintText: ShopProfileTxtConst.enterShopProfileMinimumOrder,
              fieldCubit: editShopProfileCubit.minimumOrderFieldCubit,
            ),

            // ----- ShopProfile Rating input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileRating,
              hintText: ShopProfileTxtConst.enterShopProfileRating,
              fieldCubit: editShopProfileCubit.ratingFieldCubit,
            ),

            // ----- ShopProfile Is Open Switch Button -------
            AppSwitchCard(
              title: ShopProfileTxtConst.setShopProfileIsOpen,
              activeTxt: ShopProfileTxtConst.shopProfileIsOpen,
              disableTxt: ShopProfileTxtConst.shopProfileNotIsOpen,
              onChanged: (bool value) => context
                  .read<EditShopProfileCubit>()
                  .isOpenSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopProfileCubit>()
                  .isOpenSwitchCubit
                  .state
                  .value,
            ),

            // ----- ShopProfile Is Active Switch Button -------
            AppSwitchCard(
              title: ShopProfileTxtConst.setShopProfileIsActive,
              activeTxt: ShopProfileTxtConst.shopProfileIsActive,
              disableTxt: ShopProfileTxtConst.shopProfileNotIsActive,
              onChanged: (bool value) => context
                  .read<EditShopProfileCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditShopProfileCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            // ----- ShopProfile Shop Category ID input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileShopCategoryId,
              hintText: ShopProfileTxtConst.enterShopProfileShopCategoryId,
              fieldCubit: editShopProfileCubit.shopCategoryIdFieldCubit,
            ),

            // ----- ShopProfile Shop Category Name input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileShopCategoryName,
              hintText: ShopProfileTxtConst.enterShopProfileShopCategoryName,
              fieldCubit: editShopProfileCubit.shopCategoryNameFieldCubit,
            ),

            // ----- ShopProfile Shop Category Img Url input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileShopCategoryImgUrl,
              hintText: ShopProfileTxtConst.enterShopProfileShopCategoryImgUrl,
              fieldCubit: editShopProfileCubit.shopCategoryImgUrlFieldCubit,
            ),

            // ----- ShopProfile Address Street input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressStreet,
              hintText: ShopProfileTxtConst.enterShopProfileAddressStreet,
              fieldCubit: editShopProfileCubit.addressStreetFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- ShopProfile Address City input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressCity,
              hintText: ShopProfileTxtConst.enterShopProfileAddressCity,
              fieldCubit: editShopProfileCubit.addressCityFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- ShopProfile Address State input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressState,
              hintText: ShopProfileTxtConst.enterShopProfileAddressState,
              fieldCubit: editShopProfileCubit.addressStateFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- ShopProfile Address Area input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressArea,
              hintText: ShopProfileTxtConst.enterShopProfileAddressArea,
              fieldCubit: editShopProfileCubit.addressAreaFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- ShopProfile Address Postal Code input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressPostalCode,
              hintText: ShopProfileTxtConst.enterShopProfileAddressPostalCode,
              fieldCubit: editShopProfileCubit.addressPostalCodeFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // ----- ShopProfile Address Country input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileAddressCountry,
              hintText: ShopProfileTxtConst.enterShopProfileAddressCountry,
              fieldCubit: editShopProfileCubit.addressCountryFieldCubit,
              keyboardType: TextInputType.streetAddress,
            ),

            // Pick current location
            const LocationPicker(),

            // ----- ShopProfile Description input Field -------
            ShopProfileTextField(
              labelText: ShopProfileTxtConst.shopProfileDescription,
              hintText: ShopProfileTxtConst.enterShopProfileDescription,
              fieldCubit: editShopProfileCubit.descriptionFieldCubit,
            ),

            const SizedBox(height: 8),

            ShopProfileFormSubmitButton(shopProfileId: shopProfile?.id),
          ],
        ),
      ),
    );
  }
}
