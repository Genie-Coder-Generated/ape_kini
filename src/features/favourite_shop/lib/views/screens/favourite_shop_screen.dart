import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:favourite_shop/views/widgets/create_favourite_shop_float_btn.dart';

import 'package:favourite_shop/views/widgets/favourite_shop_app_bar.dart';

import 'package:favourite_shop/views/widgets/favourite_shop_list_loader.dart';

class FavouriteShopScreen extends StatelessWidget {
  const FavouriteShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const FavouriteShopAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const FavouriteShopListLoader(),
      ),
      floatingActionButton: const CreateFavouriteShopFloatBtn(),
    );
  }
}
