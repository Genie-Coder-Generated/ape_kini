import 'package:flutter/material.dart';
import 'package:order/constants/order_txt_const.dart';
import 'order_text_field.dart';
import 'order_form_submit_button.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'package:data_parser/extensions/dart_data_type_parsers/double_extensions.dart';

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

class OrderEditForm extends StatelessWidget {
  const OrderEditForm({super.key, this.order});

  final OrderEntity? order;

  @override
  Widget build(BuildContext context) {
    final editOrderCubit = context.read<EditOrderCubit>();
    final formKey = editOrderCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditOrderCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editOrderCubit.state.isUpdate || order?.id != null
                  ? OrderTxtConst.updateOrder
                  : OrderTxtConst.newOrder,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- Order Grand Total input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderGrandTotal,
              hintText: OrderTxtConst.enterOrderGrandTotal,
              fieldCubit: editOrderCubit.grandTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Delivery Note input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryNote,
              hintText: OrderTxtConst.enterOrderDeliveryNote,
              fieldCubit: editOrderCubit.deliveryNoteFieldCubit,
            ),

            // ----- Order Delivery Phone input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryPhone,
              hintText: OrderTxtConst.enterOrderDeliveryPhone,
              fieldCubit: editOrderCubit.deliveryPhoneFieldCubit,
              keyboardType: TextInputType.phone,
            ),

            // ----- Order Sub Total input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderSubTotal,
              hintText: OrderTxtConst.enterOrderSubTotal,
              fieldCubit: editOrderCubit.subTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Total Discount input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderTotalDiscount,
              hintText: OrderTxtConst.enterOrderTotalDiscount,
              fieldCubit: editOrderCubit.totalDiscountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Total Vat input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderTotalVat,
              hintText: OrderTxtConst.enterOrderTotalVat,
              fieldCubit: editOrderCubit.totalVatFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Delivery Charge input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryCharge,
              hintText: OrderTxtConst.enterOrderDeliveryCharge,
              fieldCubit: editOrderCubit.deliveryChargeFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Paid Amount input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderPaidAmount,
              hintText: OrderTxtConst.enterOrderPaidAmount,
              fieldCubit: editOrderCubit.paidAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Due Amount input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDueAmount,
              hintText: OrderTxtConst.enterOrderDueAmount,
              fieldCubit: editOrderCubit.dueAmountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- Order Customer ID input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderCustomerId,
              hintText: OrderTxtConst.enterOrderCustomerId,
              fieldCubit: editOrderCubit.customerIdFieldCubit,
            ),

            // ----- Order Customer Name input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderCustomerName,
              hintText: OrderTxtConst.enterOrderCustomerName,
              fieldCubit: editOrderCubit.customerNameFieldCubit,
            ),

            // ----- Order Customer Img Url Picker -------
            OrderImagePicker(
              imgUrl: order?.customer?.imgUrl,
              onChanged: context
                  .read<EditOrderCubit>()
                  .customerImgUrlFieldCubit
                  .selectImage,
            ),

            // ----- Order Delivery Address Street input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryAddressStreet,
              hintText: OrderTxtConst.enterOrderDeliveryAddressStreet,
              fieldCubit: editOrderCubit.deliveryAddressStreetFieldCubit,
            ),

            // ----- Order Delivery Address City input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryAddressCity,
              hintText: OrderTxtConst.enterOrderDeliveryAddressCity,
              fieldCubit: editOrderCubit.deliveryAddressCityFieldCubit,
            ),

            // ----- Order Delivery Address Area input Field -------
            OrderTextField(
              labelText: OrderTxtConst.orderDeliveryAddressArea,
              hintText: OrderTxtConst.enterOrderDeliveryAddressArea,
              fieldCubit: editOrderCubit.deliveryAddressAreaFieldCubit,
            ),

            const SizedBox(height: 8),

            OrderFormSubmitButton(orderId: order?.id),
          ],
        ),
      ),
    );
  }
}
