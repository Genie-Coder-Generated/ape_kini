import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/wishlist_selection_cubit/wishlist_selection_cubit.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:wishlist/constants/wishlist_txt_const.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class BuildWishlistDetails extends StatelessWidget {
  const BuildWishlistDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<WishlistSelectionCubit, WishlistSelectionState>(
      builder: (context, state) {
        if (state is WishlistSelected) {
          final WishlistEntity wishlist = state.wishlistEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Wishlist Price Info -------
              Text(wishlist.price.toString(), style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No wishlist selected.');
        }
      },
    );
  }
}
