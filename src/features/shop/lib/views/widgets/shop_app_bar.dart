import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/constants/shop_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shop/views/widgets/shop_search_field.dart';

import 'shop_app_bar_action_list.dart';

class ShopAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ShopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShopTxtConst.shops,
      actions: shopAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: ShopSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
