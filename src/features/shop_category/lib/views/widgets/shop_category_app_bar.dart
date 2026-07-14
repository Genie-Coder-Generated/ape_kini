import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shop_category/views/widgets/shop_category_search_field.dart';

import 'shop_category_app_bar_action_list.dart';

class ShopCategoryAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ShopCategoryAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShopCategoryTxtConst.shopCategories,
      actions: shopCategoryAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: ShopCategorySearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
