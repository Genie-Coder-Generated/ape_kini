import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:shop_profile/views/widgets/create_shop_profile_float_btn.dart';

import 'package:shop_profile/views/widgets/shop_profile_app_bar.dart';

import 'package:shop_profile/views/widgets/shop_profile_list_loader.dart';

class ShopProfileScreen extends StatelessWidget {
  const ShopProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const ShopProfileAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const ShopProfileListLoader(),
      ),
      floatingActionButton: const CreateShopProfileFloatBtn(),
    );
  }
}
