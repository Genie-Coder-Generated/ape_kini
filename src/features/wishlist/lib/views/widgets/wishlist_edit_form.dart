import 'package:flutter/material.dart';
import 'package:wishlist/constants/wishlist_txt_const.dart';
import 'wishlist_text_field.dart';
import 'wishlist_form_submit_button.dart';
import 'package:wishlist/domain/entities/wishlist_entity.dart';
import 'package:wishlist/view_models/edit_wishlist_cubit/edit_wishlist_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class WishlistEditForm extends StatelessWidget {
  const WishlistEditForm({super.key, this.wishlist});

  final WishlistEntity? wishlist;

  @override
  Widget build(BuildContext context) {
    final editWishlistCubit = context.read<EditWishlistCubit>();
    final formKey = editWishlistCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditWishlistCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editWishlistCubit.state.isUpdate || wishlist?.id != null
                  ? WishlistTxtConst.updateWishlist
                  : WishlistTxtConst.newWishlist,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Wishlist Price input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistPrice,
              hintText: WishlistTxtConst.enterWishlistPrice,
              fieldCubit: editWishlistCubit.priceFieldCubit,
            ),

            // ----- Wishlist Shop ID input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistShopId,
              hintText: WishlistTxtConst.enterWishlistShopId,
              fieldCubit: editWishlistCubit.shopIdFieldCubit,
            ),

            // ----- Wishlist Shop Name input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistShopName,
              hintText: WishlistTxtConst.enterWishlistShopName,
              fieldCubit: editWishlistCubit.shopNameFieldCubit,
            ),

            // ----- Wishlist Shop Img Url input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistShopImgUrl,
              hintText: WishlistTxtConst.enterWishlistShopImgUrl,
              fieldCubit: editWishlistCubit.shopImgUrlFieldCubit,
            ),

            // ----- Wishlist Product ID input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistProductId,
              hintText: WishlistTxtConst.enterWishlistProductId,
              fieldCubit: editWishlistCubit.productIdFieldCubit,
            ),

            // ----- Wishlist Product Name input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistProductName,
              hintText: WishlistTxtConst.enterWishlistProductName,
              fieldCubit: editWishlistCubit.productNameFieldCubit,
            ),

            // ----- Wishlist Product Img Url input Field -------
            WishlistTextField(
              labelText: WishlistTxtConst.wishlistProductImgUrl,
              hintText: WishlistTxtConst.enterWishlistProductImgUrl,
              fieldCubit: editWishlistCubit.productImgUrlFieldCubit,
            ),

            const SizedBox(height: 8),

            WishlistFormSubmitButton(wishlistId: wishlist?.id),
          ],
        ),
      ),
    );
  }
}
