import 'package:flutter/material.dart';
import 'package:product_sub_category/constants/product_sub_category_txt_const.dart';
import 'product_sub_category_text_field.dart';
import 'product_sub_category_form_submit_button.dart';
import 'package:product_sub_category/domain/entities/product_sub_category_entity.dart';
import 'package:product_sub_category/view_models/edit_product_sub_category_cubit/edit_product_sub_category_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:product_sub_category/views/widgets/product_sub_category_image_picker.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class ProductSubCategoryEditForm extends StatelessWidget {
  const ProductSubCategoryEditForm({super.key, this.productSubCategory});

  final ProductSubCategoryEntity? productSubCategory;

  @override
  Widget build(BuildContext context) {
    final editProductSubCategoryCubit =
        context.read<EditProductSubCategoryCubit>();
    final formKey = editProductSubCategoryCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditProductSubCategoryCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editProductSubCategoryCubit.state.isUpdate ||
                      productSubCategory?.id != null
                  ? ProductSubCategoryTxtConst.updateProductSubCategory
                  : ProductSubCategoryTxtConst.newProductSubCategory,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- ProductSubCategory Image Picker -------
            ProductSubCategoryImagePicker(
              imgUrl: productSubCategory?.image,
              onChanged: context
                  .read<EditProductSubCategoryCubit>()
                  .imageFieldCubit
                  .selectImage,
            ),

            // ----- ProductSubCategory Name input Field -------
            ProductSubCategoryTextField(
              labelText: ProductSubCategoryTxtConst.productSubCategoryName,
              hintText: ProductSubCategoryTxtConst.enterProductSubCategoryName,
              fieldCubit: editProductSubCategoryCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            ProductSubCategoryFormSubmitButton(
                productSubCategoryId: productSubCategory?.id),
          ],
        ),
      ),
    );
  }
}
