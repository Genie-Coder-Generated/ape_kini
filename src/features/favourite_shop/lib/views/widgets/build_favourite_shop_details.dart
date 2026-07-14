import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/favourite_shop_selection_cubit/favourite_shop_selection_cubit.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'favourite_shop_image_picker.dart';

class BuildFavouriteShopDetails extends StatelessWidget {
  const BuildFavouriteShopDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<FavouriteShopSelectionCubit,
        FavouriteShopSelectionState>(
      builder: (context, state) {
        if (state is FavouriteShopSelected) {
          final FavouriteShopEntity favouriteShop = state.favouriteShopEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- FavouriteShop TotalDue Info -------
              Text(favouriteShop.totalDue.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- FavouriteShop ImgUrl -------
              if (favouriteShop.imgUrl == null)
                FavouriteShopImagePicker(imgUrl: favouriteShop.imgUrl),
              if (favouriteShop.imgUrl != null)
                AppCircleAvatar(imageSource: favouriteShop.imgUrl, radius: 100),

              // ----- FavouriteShop ShopName Info -------
              Text(favouriteShop.shopName ?? 'No shopName Available',
                  style: AppTextStyles.titleLarge),

              // ----- FavouriteShop Rating Info -------
              Text(favouriteShop.rating.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- FavouriteShop IsOpen Switch Button -------
              AppSwitchCard(
                title: FavouriteShopTxtConst.setFavouriteShopIsOpen,
                activeTxt: FavouriteShopTxtConst.favouriteShopIsOpen,
                disableTxt: FavouriteShopTxtConst.favouriteShopNotIsOpen,
                onChanged: (bool isOpen) => context
                    .read<EditFavouriteShopCubit>()
                    .isOpenSwitchCubit
                    .onChanged(isOpen),
                initSwitched: context
                    .read<EditFavouriteShopCubit>()
                    .isOpenSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No favouriteShop selected.');
        }
      },
    );
  }
}
