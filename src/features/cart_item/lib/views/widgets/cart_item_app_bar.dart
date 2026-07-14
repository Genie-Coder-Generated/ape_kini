import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:cart_item/constants/cart_item_txt_const.dart';

import 'cart_item_app_bar_action_list.dart';

class CartItemAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CartItemAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CartItemTxtConst.cartItems,
      actions: cartItemAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
