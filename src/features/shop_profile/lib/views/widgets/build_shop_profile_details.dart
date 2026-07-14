import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/domain/entities/shop_profile_entity.dart';
import 'package:shop_profile/view_models/shop_profile_selection_cubit/shop_profile_selection_cubit.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'shop_profile_image_picker.dart';

class BuildShopProfileDetails extends StatelessWidget {
  const BuildShopProfileDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopProfileSelectionCubit, ShopProfileSelectionState>(
      builder: (context, state) {
        if (state is ShopProfileSelected) {
          final ShopProfileEntity shopProfile = state.shopProfileEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (shopProfile.gallery != null)
                AppCircleAvatar(
                    imageSource: shopProfile.gallery?.first, radius: 100),

              // ----- ShopProfile LogoUrl -------
              if (shopProfile.logoUrl == null)
                ShopProfileImagePicker(imgUrl: shopProfile.logoUrl),
              if (shopProfile.logoUrl != null)
                AppCircleAvatar(imageSource: shopProfile.logoUrl, radius: 100),

              // ----- ShopProfile CoverImage -------
              if (shopProfile.coverImage == null)
                ShopProfileImagePicker(imgUrl: shopProfile.coverImage),
              if (shopProfile.coverImage != null)
                AppCircleAvatar(
                    imageSource: shopProfile.coverImage, radius: 100),

              // ----- ShopProfile ShopName Info -------
              Text(shopProfile.shopName ?? 'No shopName Available',
                  style: AppTextStyles.titleLarge),

              // ----- ShopProfile RatingCount Info -------
              Text(shopProfile.ratingCount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ShopProfile DeliveryCharge Info -------
              Text(shopProfile.deliveryCharge.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ShopProfile MinimumOrder Info -------
              Text(shopProfile.minimumOrder.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ShopProfile Rating Info -------
              Text(shopProfile.rating.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- ShopProfile IsOpen Switch Button -------
              AppSwitchCard(
                title: ShopProfileTxtConst.setShopProfileIsOpen,
                activeTxt: ShopProfileTxtConst.shopProfileIsOpen,
                disableTxt: ShopProfileTxtConst.shopProfileNotIsOpen,
                onChanged: (bool isOpen) => context
                    .read<EditShopProfileCubit>()
                    .isOpenSwitchCubit
                    .onChanged(isOpen),
                initSwitched: context
                    .read<EditShopProfileCubit>()
                    .isOpenSwitchCubit
                    .state
                    .value,
              ),

              // ----- ShopProfile IsActive Switch Button -------
              AppSwitchCard(
                title: ShopProfileTxtConst.setShopProfileIsActive,
                activeTxt: ShopProfileTxtConst.shopProfileIsActive,
                disableTxt: ShopProfileTxtConst.shopProfileNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditShopProfileCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditShopProfileCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No shopProfile selected.');
        }
      },
    );
  }
}
