import 'package:flutter/material.dart';

import 'package:app_style/app_style.dart';
import 'package:cart/views/widgets/create_cart_float_btn.dart';

import 'package:cart/views/widgets/cart_details_app_bar.dart';

import 'package:cart/views/widgets/build_cart_details.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/view_models/cart_selection_cubit/cart_selection_cubit.dart';

class CartDetailsScreen extends StatelessWidget {
  const CartDetailsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return PopScope(
      onPopInvokedWithResult: (_, _) =>
          context.read<CartSelectionCubit>().unSelectCart(),
      child: Scaffold(
        appBar: const CartDetailsAppBar(),
        body: Padding(
          padding: PaddingConstants.appScreenPadding,
          child: const BuildCartDetails(),
        ),
        floatingActionButton: const CreateCartFloatBtn(),
      ),
    );
  }
}
