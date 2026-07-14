import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:cart/constants/cart_txt_const.dart';

import 'cart_details_app_bar_action_list.dart';

class CartDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const CartDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: CartTxtConst.cartDetails,
      actions: cartDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
