import 'package:flutter/material.dart';
import 'package:favourite_shop/views/screens/favourite_shop_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';

class CreateFavouriteShopFloatBtn extends StatelessWidget {
  const CreateFavouriteShopFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createFavouriteShopHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const FavouriteShopEditScreen(),
        onWillPop: () => context.read<EditFavouriteShopCubit>().clear(),
      ).show(),
    );
  }
}
