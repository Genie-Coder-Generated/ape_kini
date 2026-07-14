import 'package:flutter/material.dart';
import 'package:shop/views/screens/shop_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/view_models/edit_shop_cubit/edit_shop_cubit.dart';

class CreateShopFloatBtn extends StatelessWidget {
  const CreateShopFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createShopHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ShopEditScreen(),
        onWillPop: () => context.read<EditShopCubit>().clear(),
      ).show(),
    );
  }
}
