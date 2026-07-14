import 'package:flutter/material.dart';
import 'package:favourite_shop/constants/favourite_shop_txt_const.dart';
import 'favourite_shop_text_field.dart';
import 'favourite_shop_form_submit_button.dart';
import 'package:favourite_shop/domain/entities/favourite_shop_entity.dart';
import 'package:favourite_shop/view_models/edit_favourite_shop_cubit/edit_favourite_shop_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:favourite_shop/views/widgets/favourite_shop_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class FavouriteShopEditForm extends StatelessWidget {
  const FavouriteShopEditForm({super.key, this.favouriteShop});

  final FavouriteShopEntity? favouriteShop;

  @override
  Widget build(BuildContext context) {
    final editFavouriteShopCubit = context.read<EditFavouriteShopCubit>();
    final formKey = editFavouriteShopCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditFavouriteShopCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editFavouriteShopCubit.state.isUpdate ||
                      favouriteShop?.shopId != null
                  ? FavouriteShopTxtConst.updateFavouriteShop
                  : FavouriteShopTxtConst.newFavouriteShop,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- FavouriteShop Total Due input Field -------
            FavouriteShopTextField(
              labelText: FavouriteShopTxtConst.favouriteShopTotalDue,
              hintText: FavouriteShopTxtConst.enterFavouriteShopTotalDue,
              fieldCubit: editFavouriteShopCubit.totalDueFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- FavouriteShop Img Url Picker -------
            FavouriteShopImagePicker(
              imgUrl: favouriteShop?.imgUrl,
              onChanged: context
                  .read<EditFavouriteShopCubit>()
                  .imgUrlFieldCubit
                  .selectImage,
            ),

            // ----- FavouriteShop Shop Name input Field -------
            FavouriteShopTextField(
              labelText: FavouriteShopTxtConst.favouriteShopShopName,
              hintText: FavouriteShopTxtConst.enterFavouriteShopShopName,
              fieldCubit: editFavouriteShopCubit.shopNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- FavouriteShop Rating input Field -------
            FavouriteShopTextField(
              labelText: FavouriteShopTxtConst.favouriteShopRating,
              hintText: FavouriteShopTxtConst.enterFavouriteShopRating,
              fieldCubit: editFavouriteShopCubit.ratingFieldCubit,
            ),

            // ----- FavouriteShop Is Open Switch Button -------
            AppSwitchCard(
              title: FavouriteShopTxtConst.setFavouriteShopIsOpen,
              activeTxt: FavouriteShopTxtConst.favouriteShopIsOpen,
              disableTxt: FavouriteShopTxtConst.favouriteShopNotIsOpen,
              onChanged: (bool value) => context
                  .read<EditFavouriteShopCubit>()
                  .isOpenSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditFavouriteShopCubit>()
                  .isOpenSwitchCubit
                  .state
                  .value,
            ),

            // ----- FavouriteShop Shop Category Name input Field -------
            FavouriteShopTextField(
              labelText: FavouriteShopTxtConst.favouriteShopShopCategoryName,
              hintText:
                  FavouriteShopTxtConst.enterFavouriteShopShopCategoryName,
              fieldCubit: editFavouriteShopCubit.shopCategoryNameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            FavouriteShopFormSubmitButton(
                favouriteShopId: favouriteShop?.shopId),
          ],
        ),
      ),
    );
  }
}
