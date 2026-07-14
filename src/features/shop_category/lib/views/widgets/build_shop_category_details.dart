import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/shop_category_selection_cubit/shop_category_selection_cubit.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'shop_category_image_picker.dart';

class BuildShopCategoryDetails extends StatelessWidget {
  const BuildShopCategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopCategorySelectionCubit, ShopCategorySelectionState>(
      builder: (context, state) {
        if (state is ShopCategorySelected) {
          final ShopCategoryEntity shopCategory = state.shopCategoryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- ShopCategory ImgUrl -------
              if (shopCategory.imgUrl == null)
                ShopCategoryImagePicker(imgUrl: shopCategory.imgUrl),
              if (shopCategory.imgUrl != null)
                AppCircleAvatar(imageSource: shopCategory.imgUrl, radius: 100),

              // ----- ShopCategory Name Info -------
              Text(shopCategory.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No shopCategory selected.');
        }
      },
    );
  }
}
