import 'package:flutter/material.dart';
import 'package:order_item/constants/order_item_txt_const.dart';
import 'order_item_text_field.dart';
import 'order_item_form_submit_button.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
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

class OrderItemEditForm extends StatelessWidget {
  const OrderItemEditForm({super.key, this.orderItem});

  final OrderItemEntity? orderItem;

  @override
  Widget build(BuildContext context) {
    final editOrderItemCubit = context.read<EditOrderItemCubit>();
    final formKey = editOrderItemCubit.formKey;

    return SingleChildScrollView(
      reverse: true,
      child: Form(
        key: formKey,
        autovalidateMode: AutovalidateMode.onUserInteraction,
        onPopInvokedWithResult: (_, _) =>
            context.read<EditOrderItemCubit>().clear(),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          spacing: 16.0,
          children: <Widget>[
            Text(
              editOrderItemCubit.state.isUpdate || orderItem?.id != null
                  ? OrderItemTxtConst.updateOrderItem
                  : OrderItemTxtConst.newOrderItem,
              style: Theme.of(context).textTheme.titleLarge,
            ),

            // ----- OrderItem Grand Total input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemGrandTotal,
              hintText: OrderItemTxtConst.enterOrderItemGrandTotal,
              fieldCubit: editOrderItemCubit.grandTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Delivered Quantity Grand Total input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemDeliveredQuantityGrandTotal,
              hintText:
                  OrderItemTxtConst.enterOrderItemDeliveredQuantityGrandTotal,
              fieldCubit:
                  editOrderItemCubit.deliveredQuantityGrandTotalFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Ordered Quantity input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemOrderedQuantity,
              hintText: OrderItemTxtConst.enterOrderItemOrderedQuantity,
              fieldCubit: editOrderItemCubit.orderedQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Delivered Quantity input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemDeliveredQuantity,
              hintText: OrderItemTxtConst.enterOrderItemDeliveredQuantity,
              fieldCubit: editOrderItemCubit.deliveredQuantityFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Total Price input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemTotalPrice,
              hintText: OrderItemTxtConst.enterOrderItemTotalPrice,
              fieldCubit: editOrderItemCubit.totalPriceFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Total Discount input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemTotalDiscount,
              hintText: OrderItemTxtConst.enterOrderItemTotalDiscount,
              fieldCubit: editOrderItemCubit.totalDiscountFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Total Vat input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemTotalVat,
              hintText: OrderItemTxtConst.enterOrderItemTotalVat,
              fieldCubit: editOrderItemCubit.totalVatFieldCubit,
              keyboardType: TextInputType.number,
            ),

            // ----- OrderItem Selected Unit Unit Name input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemSelectedUnitUnitName,
              hintText: OrderItemTxtConst.enterOrderItemSelectedUnitUnitName,
              fieldCubit: editOrderItemCubit.selectedUnitUnitNameFieldCubit,
            ),

            // ----- OrderItem Selected Unit Unit Price input Field -------
            OrderItemTextField(
              labelText: OrderItemTxtConst.orderItemSelectedUnitUnitPrice,
              hintText: OrderItemTxtConst.enterOrderItemSelectedUnitUnitPrice,
              fieldCubit: editOrderItemCubit.selectedUnitUnitPriceFieldCubit,
            ),

            const SizedBox(height: 8),

            OrderItemFormSubmitButton(orderItemId: orderItem?.id),
          ],
        ),
      ),
    );
  }
}
