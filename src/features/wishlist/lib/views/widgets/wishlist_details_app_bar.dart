import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:wishlist/constants/wishlist_txt_const.dart';

import 'wishlist_details_app_bar_action_list.dart';

class WishlistDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const WishlistDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: WishlistTxtConst.wishlistDetails,
      actions: wishlistDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
