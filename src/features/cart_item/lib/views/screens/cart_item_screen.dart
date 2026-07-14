import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cart_item/views/widgets/create_cart_item_float_btn.dart';

import 'package:cart_item/views/widgets/cart_item_app_bar.dart';

import 'package:cart_item/views/widgets/cart_item_list_loader.dart';

class CartItemScreen extends StatelessWidget {
  const CartItemScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CartItemAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const CartItemListLoader(),
      ),
      floatingActionButton: const CreateCartItemFloatBtn(),
    );
  }
}
