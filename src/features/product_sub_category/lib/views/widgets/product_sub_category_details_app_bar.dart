import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';

import 'product_sub_category_details_app_bar_action_list.dart';

class ProductSubCategoryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductSubCategoryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ProductSubCategoryTxtConst.productSubCategoryDetails,
      actions: productSubCategoryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
