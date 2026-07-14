import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:cart_item/constants/cart_item_txt_const.dart';

import 'cart_item_details_app_bar_action_list.dart';

class CartItemDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const CartItemDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CartItemTxtConst.cartItemDetails,
      actions: cartItemDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
