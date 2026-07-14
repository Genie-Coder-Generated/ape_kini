import 'package:flutter/material.dart';
import 'package:cart/constants/cart_txt_const.dart';
import 'cart_text_field.dart';
import 'cart_form_submit_button.dart';
import 'package:cart/domain/entities/cart_entity.dart';
import 'package:cart/view_models/edit_cart_cubit/edit_cart_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

import 'package:reusable_editor/views/widgets/app_input_fields/app_date_picker.dart';
import 'package:intl/intl.dart';

class CartEditForm extends StatelessWidget {
  const CartEditForm({super.key, this.cart});

  final CartEntity? cart;

  @override
  Widget build(BuildContext context) {
    final editCartCubit = context.read<EditCartCubit>();
    final formKey = editCartCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditCartCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editCartCubit.state.isUpdate || cart?.id != null
                  ? CartTxtConst.updateCart
                  : CartTxtConst.newCart,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Cart Grand Total input Field -------
            CartTextField(
              labelText: CartTxtConst.cartGrandTotal,
              hintText: CartTxtConst.enterCartGrandTotal,
              fieldCubit: editCartCubit.grandTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cart Sub Total input Field -------
            CartTextField(
              labelText: CartTxtConst.cartSubTotal,
              hintText: CartTxtConst.enterCartSubTotal,
              fieldCubit: editCartCubit.subTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cart Discount Total input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDiscountTotal,
              hintText: CartTxtConst.enterCartDiscountTotal,
              fieldCubit: editCartCubit.discountTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cart Vat Total input Field -------
            CartTextField(
              labelText: CartTxtConst.cartVatTotal,
              hintText: CartTxtConst.enterCartVatTotal,
              fieldCubit: editCartCubit.vatTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cart Delivery Charge input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryCharge,
              hintText: CartTxtConst.enterCartDeliveryCharge,
              fieldCubit: editCartCubit.deliveryChargeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Cart Shop ID input Field -------
            CartTextField(
              labelText: CartTxtConst.cartShopId,
              hintText: CartTxtConst.enterCartShopId,
              fieldCubit: editCartCubit.shopIdFieldCubit,
            ),

            // ----- Cart Shop Name input Field -------
            CartTextField(
              labelText: CartTxtConst.cartShopName,
              hintText: CartTxtConst.enterCartShopName,
              fieldCubit: editCartCubit.shopNameFieldCubit,
            ),

            // ----- Cart Shop Img Url input Field -------
            CartTextField(
              labelText: CartTxtConst.cartShopImgUrl,
              hintText: CartTxtConst.enterCartShopImgUrl,
              fieldCubit: editCartCubit.shopImgUrlFieldCubit,
            ),

            // ----- Cart Customer ID input Field -------
            CartTextField(
              labelText: CartTxtConst.cartCustomerId,
              hintText: CartTxtConst.enterCartCustomerId,
              fieldCubit: editCartCubit.customerIdFieldCubit,
            ),

            // ----- Cart Customer Name input Field -------
            CartTextField(
              labelText: CartTxtConst.cartCustomerName,
              hintText: CartTxtConst.enterCartCustomerName,
              fieldCubit: editCartCubit.customerNameFieldCubit,
            ),

            // ----- Cart Customer Img Url input Field -------
            CartTextField(
              labelText: CartTxtConst.cartCustomerImgUrl,
              hintText: CartTxtConst.enterCartCustomerImgUrl,
              fieldCubit: editCartCubit.customerImgUrlFieldCubit,
            ),

            // ----- Cart Delivery Address ID input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressId,
              hintText: CartTxtConst.enterCartDeliveryAddressId,
              fieldCubit: editCartCubit.deliveryAddressIdFieldCubit,
            ),

            // ----- Cart Delivery Address Label input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressLabel,
              hintText: CartTxtConst.enterCartDeliveryAddressLabel,
              fieldCubit: editCartCubit.deliveryAddressLabelFieldCubit,
            ),

            // ----- Cart Delivery Address Street input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressStreet,
              hintText: CartTxtConst.enterCartDeliveryAddressStreet,
              fieldCubit: editCartCubit.deliveryAddressStreetFieldCubit,
            ),

            // ----- Cart Delivery Address City input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressCity,
              hintText: CartTxtConst.enterCartDeliveryAddressCity,
              fieldCubit: editCartCubit.deliveryAddressCityFieldCubit,
            ),

            // ----- Cart Delivery Address State input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressState,
              hintText: CartTxtConst.enterCartDeliveryAddressState,
              fieldCubit: editCartCubit.deliveryAddressStateFieldCubit,
            ),

            // ----- Cart Delivery Address Area input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressArea,
              hintText: CartTxtConst.enterCartDeliveryAddressArea,
              fieldCubit: editCartCubit.deliveryAddressAreaFieldCubit,
            ),

            // ----- Cart Delivery Address Postal Code input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressPostalCode,
              hintText: CartTxtConst.enterCartDeliveryAddressPostalCode,
              fieldCubit: editCartCubit.deliveryAddressPostalCodeFieldCubit,
            ),

            // ----- Cart Delivery Address Country input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressCountry,
              hintText: CartTxtConst.enterCartDeliveryAddressCountry,
              fieldCubit: editCartCubit.deliveryAddressCountryFieldCubit,
            ),

            // ----- Cart Delivery Address Latitude input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressLatitude,
              hintText: CartTxtConst.enterCartDeliveryAddressLatitude,
              fieldCubit: editCartCubit.deliveryAddressLatitudeFieldCubit,
            ),

            // ----- Cart Delivery Address Longitude input Field -------
            CartTextField(
              labelText: CartTxtConst.cartDeliveryAddressLongitude,
              hintText: CartTxtConst.enterCartDeliveryAddressLongitude,
              fieldCubit: editCartCubit.deliveryAddressLongitudeFieldCubit,
            ),

            const SizedBox(height: 8),

            CartFormSubmitButton(cartId: cart?.id),
          ],
        ),
      ),
    );
  }
}
