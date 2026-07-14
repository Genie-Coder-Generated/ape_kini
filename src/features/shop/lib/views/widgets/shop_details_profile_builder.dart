import 'package:app_constants/constants/image_path_const.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:shop/domain/entities/shop_entity.dart';
import 'package:shop/view_models/shop_selection_cubit/shop_selection_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

import 'package:reusable_app_bar/views/widgets/avatar_title_sub_title_builder.dart';

class ShopDetailsProfileBuilder extends StatelessWidget {
  const ShopDetailsProfileBuilder({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ShopSelectionCubit, ShopSelectionState>(
        builder: (context, selectionState) {
      final ShopEntity? shop =
          selectionState is ShopSelected ? selectionState.shopEntity : null;

      return ProfileHeader(
        avatarRadius: 25,
        titleTxtStyle: AppTextStyles.white16,
      );
    });
  }
}
