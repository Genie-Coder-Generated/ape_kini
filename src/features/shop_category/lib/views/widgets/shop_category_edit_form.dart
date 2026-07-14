import 'package:flutter/material.dart';
import 'package:shop_category/constants/shop_category_txt_const.dart';
import 'shop_category_text_field.dart';
import 'shop_category_form_submit_button.dart';
import 'package:shop_category/domain/entities/shop_category_entity.dart';
import 'package:shop_category/view_models/edit_shop_category_cubit/edit_shop_category_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:shop_category/views/widgets/shop_category_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ShopCategoryEditForm extends StatelessWidget {
  const ShopCategoryEditForm({super.key, this.shopCategory});

  final ShopCategoryEntity? shopCategory;

  @override
  Widget build(BuildContext context) {
    final editShopCategoryCubit = context.read<EditShopCategoryCubit>();
    final formKey = editShopCategoryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditShopCategoryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editShopCategoryCubit.state.isUpdate || shopCategory?.id != null
                  ? ShopCategoryTxtConst.updateShopCategory
                  : ShopCategoryTxtConst.newShopCategory,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ShopCategory Img Url Picker -------
            ShopCategoryImagePicker(
              imgUrl: shopCategory?.imgUrl,
              onChanged: context
                  .read<EditShopCategoryCubit>()
                  .imgUrlFieldCubit
                  .selectImage,
            ),

            // ----- ShopCategory Name input Field -------
            ShopCategoryTextField(
              labelText: ShopCategoryTxtConst.shopCategoryName,
              hintText: ShopCategoryTxtConst.enterShopCategoryName,
              fieldCubit: editShopCategoryCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            ShopCategoryFormSubmitButton(shopCategoryId: shopCategory?.id),
          ],
        ),
      ),
    );
  }
}
