import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/view_models/product_selection_cubit/product_selection_cubit.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:product/constants/product_txt_const.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'product_image_picker.dart';

class BuildProductDetails extends StatelessWidget {
  const BuildProductDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSelectionCubit, ProductSelectionState>(
      builder: (context, state) {
        if (state is ProductSelected) {
          final ProductEntity product = state.productEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Product ImgUrl -------
              if (product.imgUrl == null)
                ProductImagePicker(imgUrl: product.imgUrl),
              if (product.imgUrl != null)
                AppCircleAvatar(imageSource: product.imgUrl, radius: 100),

              // ----- Product Name Info -------
              Text(product.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),

              // ----- Product BarCode Info -------
              Text(product.barCode ?? 'No barCode Available',
                  style: AppTextStyles.titleLarge),

              // ----- Product Brand Info -------
              Text(product.brand ?? 'No brand Available',
                  style: AppTextStyles.titleLarge),

              // ----- Product Vat Info -------
              Text(product.vat.toString(), style: AppTextStyles.titleLarge),

              // ----- Product Duration Info -------
              Text(product.duration.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Product RatingCount Info -------
              Text(product.ratingCount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Product Rating Info -------
              Text(product.rating.toString(), style: AppTextStyles.titleLarge),

              // ----- Product IsActive Switch Button -------
              AppSwitchCard(
                title: ProductTxtConst.setProductIsActive,
                activeTxt: ProductTxtConst.productIsActive,
                disableTxt: ProductTxtConst.productNotIsActive,
                onChanged: (bool isActive) => context
                    .read<EditProductCubit>()
                    .isActiveSwitchCubit
                    .onChanged(isActive),
                initSwitched: context
                    .read<EditProductCubit>()
                    .isActiveSwitchCubit
                    .state
                    .value,
              ),

              // ----- Product IsFeatured Switch Button -------
              AppSwitchCard(
                title: ProductTxtConst.setProductIsFeatured,
                activeTxt: ProductTxtConst.productIsFeatured,
                disableTxt: ProductTxtConst.productNotIsFeatured,
                onChanged: (bool isFeatured) => context
                    .read<EditProductCubit>()
                    .isFeaturedSwitchCubit
                    .onChanged(isFeatured),
                initSwitched: context
                    .read<EditProductCubit>()
                    .isFeaturedSwitchCubit
                    .state
                    .value,
              ),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No product selected.');
        }
      },
    );
  }
}
