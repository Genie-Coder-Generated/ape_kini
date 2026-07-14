import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/view_models/product_category_selection_cubit/product_category_selection_cubit.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:product_category/constants/product_category_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'product_category_image_picker.dart';

class BuildProductCategoryDetails extends StatelessWidget {
  const BuildProductCategoryDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductCategorySelectionCubit,
        ProductCategorySelectionState>(
      builder: (context, state) {
        if (state is ProductCategorySelected) {
          final ProductCategoryEntity productCategory =
              state.productCategoryEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- ProductCategory Image -------
              if (productCategory.image == null)
                ProductCategoryImagePicker(imgUrl: productCategory.image),
              if (productCategory.image != null)
                AppCircleAvatar(
                    imageSource: productCategory.image, radius: 100),

              // ----- ProductCategory Name Info -------
              Text(productCategory.name ?? 'No name Available',
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(
              title: 'No productCategory selected.');
        }
      },
    );
  }
}
