import 'package:flutter/material.dart';
import 'package:product/constants/product_txt_const.dart';
import 'product_text_field.dart';
import 'product_form_submit_button.dart';
import 'package:product/domain/entities/product_entity.dart';
import 'package:product/view_models/edit_product_cubit/edit_product_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:product/views/widgets/product_image_picker.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_switch_btn/app_switch_card.dart';

class ProductEditForm extends StatelessWidget {
  const ProductEditForm({super.key, this.product});

  final ProductEntity? product;

  @override
  Widget build(BuildContext context) {
    final editProductCubit = context.read<EditProductCubit>();
    final formKey = editProductCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditProductCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editProductCubit.state.isUpdate || product?.id != null
                  ? ProductTxtConst.updateProduct
                  : ProductTxtConst.newProduct,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Product Img Url Picker -------
            ProductImagePicker(
              imgUrl: product?.imgUrl,
              onChanged:
                  context.read<EditProductCubit>().imgUrlFieldCubit.selectImage,
            ),

            // ----- Product Name input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productName,
              hintText: ProductTxtConst.enterProductName,
              fieldCubit: editProductCubit.nameFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Product Bar Code input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productBarCode,
              hintText: ProductTxtConst.enterProductBarCode,
              fieldCubit: editProductCubit.barCodeFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Product Brand input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productBrand,
              hintText: ProductTxtConst.enterProductBrand,
              fieldCubit: editProductCubit.brandFieldCubit,
              keyboardType: TextInputType.name,
            ),

            // ----- Product Vat input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productVat,
              hintText: ProductTxtConst.enterProductVat,
              fieldCubit: editProductCubit.vatFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Product Duration input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDuration,
              hintText: ProductTxtConst.enterProductDuration,
              fieldCubit: editProductCubit.durationFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Product Rating Count input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productRatingCount,
              hintText: ProductTxtConst.enterProductRatingCount,
              fieldCubit: editProductCubit.ratingCountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Product Rating input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productRating,
              hintText: ProductTxtConst.enterProductRating,
              fieldCubit: editProductCubit.ratingFieldCubit,
            ),

            // ----- Product Is Active Switch Button -------
            AppSwitchCard(
              title: ProductTxtConst.setProductIsActive,
              activeTxt: ProductTxtConst.productIsActive,
              disableTxt: ProductTxtConst.productNotIsActive,
              onChanged: (bool value) => context
                  .read<EditProductCubit>()
                  .isActiveSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditProductCubit>()
                  .isActiveSwitchCubit
                  .state
                  .value,
            ),

            // ----- Product Is Featured Switch Button -------
            AppSwitchCard(
              title: ProductTxtConst.setProductIsFeatured,
              activeTxt: ProductTxtConst.productIsFeatured,
              disableTxt: ProductTxtConst.productNotIsFeatured,
              onChanged: (bool value) => context
                  .read<EditProductCubit>()
                  .isFeaturedSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditProductCubit>()
                  .isFeaturedSwitchCubit
                  .state
                  .value,
            ),

            // ----- Product Shop Category ID input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productShopCategoryId,
              hintText: ProductTxtConst.enterProductShopCategoryId,
              fieldCubit: editProductCubit.shopCategoryIdFieldCubit,
            ),

            // ----- Product Shop Category Name input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productShopCategoryName,
              hintText: ProductTxtConst.enterProductShopCategoryName,
              fieldCubit: editProductCubit.shopCategoryNameFieldCubit,
            ),

            // ----- Product Shop Category Image input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productShopCategoryImage,
              hintText: ProductTxtConst.enterProductShopCategoryImage,
              fieldCubit: editProductCubit.shopCategoryImageFieldCubit,
            ),

            // ----- Product Product Category ID input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productProductCategoryId,
              hintText: ProductTxtConst.enterProductProductCategoryId,
              fieldCubit: editProductCubit.productCategoryIdFieldCubit,
            ),

            // ----- Product Product Category Name input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productProductCategoryName,
              hintText: ProductTxtConst.enterProductProductCategoryName,
              fieldCubit: editProductCubit.productCategoryNameFieldCubit,
            ),

            // ----- Product Product Category Image input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productProductCategoryImage,
              hintText: ProductTxtConst.enterProductProductCategoryImage,
              fieldCubit: editProductCubit.productCategoryImageFieldCubit,
            ),

            // ----- Product Duration Unit Unit ID input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDurationUnitUnitId,
              hintText: ProductTxtConst.enterProductDurationUnitUnitId,
              fieldCubit: editProductCubit.durationUnitUnitIdFieldCubit,
            ),

            // ----- Product Duration Unit Unit Name input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDurationUnitUnitName,
              hintText: ProductTxtConst.enterProductDurationUnitUnitName,
              fieldCubit: editProductCubit.durationUnitUnitNameFieldCubit,
            ),

            // ----- Product Duration Unit Short Name input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDurationUnitShortName,
              hintText: ProductTxtConst.enterProductDurationUnitShortName,
              fieldCubit: editProductCubit.durationUnitShortNameFieldCubit,
            ),

            // ----- Product Duration Unit Conversion Factor input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDurationUnitConversionFactor,
              hintText:
                  ProductTxtConst.enterProductDurationUnitConversionFactor,
              fieldCubit:
                  editProductCubit.durationUnitConversionFactorFieldCubit,
            ),

            // ----- Product Selling Unit ID input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productSellingUnitId,
              hintText: ProductTxtConst.enterProductSellingUnitId,
              fieldCubit: editProductCubit.sellingUnitIdFieldCubit,
            ),

            // ----- Product Selling Unit Unit Price input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productSellingUnitUnitPrice,
              hintText: ProductTxtConst.enterProductSellingUnitUnitPrice,
              fieldCubit: editProductCubit.sellingUnitUnitPriceFieldCubit,
            ),

            // ----- Product Selling Unit Is Default Switch Button -------
            AppSwitchCard(
              title: ProductTxtConst.setProductSellingUnitIsDefault,
              activeTxt: ProductTxtConst.productSellingUnitIsDefault,
              disableTxt: ProductTxtConst.productNotSellingUnitIsDefault,
              onChanged: (bool value) => context
                  .read<EditProductCubit>()
                  .sellingUnitIsDefaultSwitchCubit
                  .onChanged(value),
              initSwitched: context
                  .read<EditProductCubit>()
                  .sellingUnitIsDefaultSwitchCubit
                  .state
                  .value,
            ),

            // ----- Product Description input Field -------
            ProductTextField(
              labelText: ProductTxtConst.productDescription,
              hintText: ProductTxtConst.enterProductDescription,
              fieldCubit: editProductCubit.descriptionFieldCubit,
              keyboardType: TextInputType.name,
            ),

            const SizedBox(height: 8),

            ProductFormSubmitButton(productId: product?.id),
          ],
        ),
      ),
    );
  }
}
