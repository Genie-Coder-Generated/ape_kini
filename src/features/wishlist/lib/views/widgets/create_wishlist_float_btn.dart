import 'package:flutter/material.dart';
import 'package:wishlist/views/screens/wishlist_edit_screen.dart';
import 'package:reusable_bottom_sheet/reusable_bottom_sheet.dart';
import 'package:app_float_button/app_float_button.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';

class CreateWishlistFloatBtn extends StatelessWidget {
  const CreateWishlistFloatBtn({super.key});

  @override
  Widget build(BuildContext context) {
    return AppFloatingActionBtn(
      tag: 'createWishlistHeroTag',
      onPressed: () => AdaptiveBottomSheet<void>(
        context: context,
        child: const WishlistEditScreen(),
        onWillPop: () => context.read<EditWishlistCubit>().clear(),
      ).show(),
    );
  }
}
