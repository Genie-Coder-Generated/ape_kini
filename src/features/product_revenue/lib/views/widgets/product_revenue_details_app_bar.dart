import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:product_revenue/product_revenue.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class ProductRevenueDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductRevenueDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ProductRevenueSelectionCubit,
        ProductRevenueSelectionState>(
      builder: (context, selectionState) {
        final ProductRevenueEntity? productRevenue =
            selectionState is ProductRevenueSelected
                ? selectionState.productRevenueEntity
                : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
