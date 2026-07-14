import 'package:flutter/material.dart';
import 'package:product_category/constants/product_category_txt_const.dart';
import 'product_category_text_field.dart';
import 'product_category_form_submit_button.dart';
import 'package:product_category/domain/entities/product_category_entity.dart';
import 'package:product_category/view_models/edit_product_category_cubit/edit_product_category_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:product_category/views/widgets/product_category_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ProductCategoryEditForm extends StatelessWidget {
  const ProductCategoryEditForm({super.key, this.productCategory});

  final ProductCategoryEntity? productCategory;

  @override
  Widget build(BuildContext context) {
    final editProductCategoryCubit = context.read<EditProductCategoryCubit>();
    final formKey = editProductCategoryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditProductCategoryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editProductCategoryCubit.state.isUpdate ||
                      productCategory?.id != null
                  ? ProductCategoryTxtConst.updateProductCategory
                  : ProductCategoryTxtConst.newProductCategory,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ProductCategory Image Picker -------
            ProductCategoryImagePicker(
              imgUrl: productCategory?.image,
              onChanged: context
                  .read<EditProductCategoryCubit>()
                  .imageFieldCubit
                  .selectImage,
            ),

            // ----- ProductCategory Name input Field -------
            ProductCategoryTextField(
              labelText: ProductCategoryTxtConst.productCategoryName,
              hintText: ProductCategoryTxtConst.enterProductCategoryName,
              fieldCubit: editProductCategoryCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            ProductCategoryFormSubmitButton(
                productCategoryId: productCategory?.id),
          ],
        ),
      ),
    );
  }
}
