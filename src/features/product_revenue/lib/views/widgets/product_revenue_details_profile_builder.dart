import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/domain/entities/product_revenue_entity.dart';
import 'package:product_revenue/view_models/product_revenue_selection_cubit/product_revenue_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class ProductRevenueDetailsProfileBuilder extends StatelessWidget {
  const ProductRevenueDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductRevenueSelectionCubit,
        ProductRevenueSelectionState>(builder: (context, selectionState) {
      final ProductRevenueEntity? productRevenue =
          selectionState is ProductRevenueSelected
              ? selectionState.productRevenueEntity
              : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
