import 'package:flutter/material.dart';
import 'package:shop_category/views/screens/shop_category_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';

class CreateShopCategoryFloatBtn extends StatelessWidget {
  const CreateShopCategoryFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createShopCategoryHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ShopCategoryEditScreen(),
        onWillPop: () => context.read<EditShopCategoryCubit>().clear(),
      ).show(),
    );
  }
}
