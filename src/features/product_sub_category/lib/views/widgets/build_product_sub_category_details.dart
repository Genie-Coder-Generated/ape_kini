import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/view_models/product_sub_category_selection_cubit/product_sub_category_selection_cubit.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'product_sub_category_image_picker.dart';

class BuildProductSubCategoryDetails extends StatelessWidget {
  const BuildProductSubCategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductSubCategorySelectionCubit,
        ProductSubCategorySelectionState>(
      builder: (context, state) {
        if (state is ProductSubCategorySelected) {
          final ProductSubCategoryEntity productSubCategory =
              state.productSubCategoryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- ProductSubCategory Image -------
              if (productSubCategory.image == null)
                ProductSubCategoryImagePicker(imgUrl: productSubCategory.image),
              if (productSubCategory.image != null)
                AppCircleAvatar(
                    imageSource: productSubCategory.image, radius: 100),

              // ----- ProductSubCategory Name Info -------
              Text(productSubCategory.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No productSubCategory selected.');
        }
      },
    );
  }
}
