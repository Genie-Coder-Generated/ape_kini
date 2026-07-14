import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';

import 'favourite_shop_details_app_bar_action_list.dart';

class FavouriteShopDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const FavouriteShopDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: FavouriteShopTxtConst.favouriteShopDetails,
      actions: favouriteShopDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
