import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cart/views/widgets/create_cart_float_btn.dart';

import 'package:cart/views/widgets/cart_app_bar.dart';

import 'package:cart/views/widgets/cart_list_loader.dart';

class CartScreen extends StatelessWidget {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CartAppBar(),
      body: Padding(
        padding: PaddingConstants.appScreenPadding,
        child: const CartListLoader(),
      ),
      floatingActionButton: const CreateCartFloatBtn(),
    );
  }
}
