import 'package:flutter/material.dart';
import 'package:cart_item/views/screens/cart_item_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';

class CreateCartItemFloatBtn extends StatelessWidget {
  const CreateCartItemFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createCartItemHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const CartItemEditScreen(),
        onWillPop: () => context.read<EditCartItemCubit>().clear(),
      ).show(),
    );
  }
}
