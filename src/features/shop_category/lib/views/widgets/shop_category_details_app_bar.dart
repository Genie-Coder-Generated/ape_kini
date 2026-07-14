import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';

import 'shop_category_details_app_bar_action_list.dart';

class ShopCategoryDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ShopCategoryDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShopCategoryTxtConst.shopCategoryDetails,
      actions: shopCategoryDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
