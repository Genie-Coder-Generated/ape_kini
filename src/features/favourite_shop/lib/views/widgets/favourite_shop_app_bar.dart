import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'package:reusable_app_bar/views/app_bars/normal_app_bar.dart';
import 'package:favourite_shop/views/widgets/favourite_shop_search_field.dart';

import 'favourite_shop_app_bar_action_list.dart';

class FavouriteShopAppBar extends StatelessWidget
    implements PreferredSizeWidget {
  const FavouriteShopAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return NormalAppBar(
      title: FavouriteShopTxtConst.favouriteShops,
      actions: favouriteShopAppBarActionList,
      bottomChild: const Padding(
        padding: EdgeInsets.all(8.0),
        child: FavouriteShopSearchField(),
      ),
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight + 80);
}
