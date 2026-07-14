import 'package:flutter/material.dart';
import 'package:cart_item/constants/cart_item_txt_const.dart';
import 'cart_item_text_field.dart';
import 'cart_item_form_submit_button.dart';
import 'package:cart_item/domain/entities/cart_item_entity.dart';
import 'package:cart_item/view_models/edit_cart_item_cubit/edit_cart_item_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class CartItemEditForm extends StatelessWidget {
  const CartItemEditForm({super.key, this.cartItem});

  final CartItemEntity? cartItem;

  @override
  Widget build(BuildContext context) {
    final editCartItemCubit = context.read<EditCartItemCubit>();
    final formKey = editCartItemCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditCartItemCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editCartItemCubit.state.isUpdate || cartItem?.id != null
                  ? CartItemTxtConst.updateCartItem
                  : CartItemTxtConst.newCartItem,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- CartItem Quantity input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemQuantity,
              hintText: CartItemTxtConst.enterCartItemQuantity,
              fieldCubit: editCartItemCubit.quantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Total Weight input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemTotalWeight,
              hintText: CartItemTxtConst.enterCartItemTotalWeight,
              fieldCubit: editCartItemCubit.totalWeightFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Sub Total input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemSubTotal,
              hintText: CartItemTxtConst.enterCartItemSubTotal,
              fieldCubit: editCartItemCubit.subTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Total Discount input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemTotalDiscount,
              hintText: CartItemTxtConst.enterCartItemTotalDiscount,
              fieldCubit: editCartItemCubit.totalDiscountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Total Vat input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemTotalVat,
              hintText: CartItemTxtConst.enterCartItemTotalVat,
              fieldCubit: editCartItemCubit.totalVatFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Grand Total input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemGrandTotal,
              hintText: CartItemTxtConst.enterCartItemGrandTotal,
              fieldCubit: editCartItemCubit.grandTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- CartItem Product Product ID input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemProductProductId,
              hintText: CartItemTxtConst.enterCartItemProductProductId,
              fieldCubit: editCartItemCubit.productProductIdFieldCubit,
            ),

            // ----- CartItem Product Product Name input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemProductProductName,
              hintText: CartItemTxtConst.enterCartItemProductProductName,
              fieldCubit: editCartItemCubit.productProductNameFieldCubit,
            ),

            // ----- CartItem Product Product Image input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemProductProductImage,
              hintText: CartItemTxtConst.enterCartItemProductProductImage,
              fieldCubit: editCartItemCubit.productProductImageFieldCubit,
            ),

            // ----- CartItem Product Brand input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemProductBrand,
              hintText: CartItemTxtConst.enterCartItemProductBrand,
              fieldCubit: editCartItemCubit.productBrandFieldCubit,
            ),

            // ----- CartItem Product Duration input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemProductDuration,
              hintText: CartItemTxtConst.enterCartItemProductDuration,
              fieldCubit: editCartItemCubit.productDurationFieldCubit,
            ),

            // ----- CartItem Selected Unit ID input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemSelectedUnitId,
              hintText: CartItemTxtConst.enterCartItemSelectedUnitId,
              fieldCubit: editCartItemCubit.selectedUnitIdFieldCubit,
            ),

            // ----- CartItem Selected Unit Unit Name input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemSelectedUnitUnitName,
              hintText: CartItemTxtConst.enterCartItemSelectedUnitUnitName,
              fieldCubit: editCartItemCubit.selectedUnitUnitNameFieldCubit,
            ),

            // ----- CartItem Selected Unit Unit Price input Field -------
            CartItemTextField(
              labelText: CartItemTxtConst.cartItemSelectedUnitUnitPrice,
              hintText: CartItemTxtConst.enterCartItemSelectedUnitUnitPrice,
              fieldCubit: editCartItemCubit.selectedUnitUnitPriceFieldCubit,
            ),

            const SizedBox(height: 8),

            CartItemFormSubmitButton(cartItemId: cartItem?.id),
          ],
        ),
      ),
    );
  }
}
