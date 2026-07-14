import 'package:flutter/material.dart';
import 'package:cart/views/screens/cart_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';

class CreateCartFloatBtn extends StatelessWidget {
  const CreateCartFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createCartHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const CartEditScreen(),
        onWillPop: () => context.read<EditCartCubit>().clear(),
      ).show(),
    );
  }
}
