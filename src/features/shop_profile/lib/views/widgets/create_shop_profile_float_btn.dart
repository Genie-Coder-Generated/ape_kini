import 'package:flutter/material.dart';
import 'package:shop_profile/views/screens/shop_profile_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop_profile/view_models/edit_shop_profile_cubit/edit_shop_profile_cubit.dart';

class CreateShopProfileFloatBtn extends StatelessWidget {
  const CreateShopProfileFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createShopProfileHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const ShopProfileEditScreen(),
        onWillPop: () => context.read<EditShopProfileCubit>().clear(),
      ).show(),
    );
  }
}
