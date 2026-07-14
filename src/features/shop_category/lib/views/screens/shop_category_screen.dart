import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop_category/views/widgets/create_shop_category_float_btn.dart';

import 'package:shop_category/views/widgets/shop_category_app_bar.dart';

import 'package:drawer/drawer.dart';

import 'package:shop_category/views/widgets/shop_category_list_loader.dart';

class ShopCategoryScreen extends StatelessWidget {
  const ShopCategoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ShopCategoryAppBar(),
      drawer: const AppDrawer(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ShopCategoryListLoader(),
      ),
      floatingActionButton: const CreateShopCategoryFloatBtn(),
    );
  }
}
