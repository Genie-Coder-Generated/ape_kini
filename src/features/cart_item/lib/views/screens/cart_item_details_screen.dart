import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cart_item/views/widgets/create_cart_item_float_btn.dart';

import 'package:cart_item/views/widgets/cart_item_details_app_bar.dart';

import 'package:cart_item/views/widgets/build_cart_item_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/view_models/cart_item_selection_cubit/cart_item_selection_cubit.dart';

class CartItemDetailsScreen extends StatelessWidget {
  const CartItemDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<CartItemSelectionCubit>().unSelectCartItem(),
      child: Scaffold(
        appBar: const CartItemDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildCartItemDetails(),
        ),
        floatingActionButton: const CreateCartItemFloatBtn(),
      ),
    );
  }
}
