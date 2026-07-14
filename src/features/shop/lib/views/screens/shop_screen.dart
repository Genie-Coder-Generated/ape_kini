import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop/views/widgets/create_shop_float_btn.dart';

import 'package:shop/views/widgets/shop_app_bar.dart';

import 'package:drawer/drawer.dart';

import 'package:shop/views/widgets/shop_list_loader.dart';

class ShopScreen extends StatelessWidget {
  const ShopScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ShopAppBar(),
      drawer: const AppDrawer(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ShopListLoader(),
      ),
      floatingActionButton: const CreateShopFloatBtn(),
    );
  }
}
