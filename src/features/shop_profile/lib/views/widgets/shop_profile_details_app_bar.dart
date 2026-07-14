import 'package:flutter/material.dart';

import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:shop_profile/constants/shop_profile_txt_const.dart';

import 'shop_profile_details_app_bar_action_list.dart';

class ShopProfileDetailsAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const ShopProfileDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: ShopProfileTxtConst.shopProfileDetails,
      actions: shopProfileDetailsAppBarActionList,
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
