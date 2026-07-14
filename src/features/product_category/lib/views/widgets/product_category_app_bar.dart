import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:product_category/constants/product_category_txt_const.dart';

import 'product_category_app_bar_action_list.dart';

class ProductCategoryAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ProductCategoryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ProductCategoryTxtConst.productCategories,
      actions: productCategoryAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
