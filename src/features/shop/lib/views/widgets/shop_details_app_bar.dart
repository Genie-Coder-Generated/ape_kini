import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/shop.dart';
import 'package:reusable_app_bar/reusable_app_bar.dart';

class ShopDetailsAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ShopDetailsAppBar({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopSelectionCubit, ShopSelectionState>(
      builder: (context, selectionState) {
        final ShopEntity? shop =
            selectionState is ShopSelected ? selectionState.shopEntity : null;

        return TitleSubTitleProfileAppBar();
      },
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(kToolbarHeight);
}
