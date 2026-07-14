import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';
import 'package:order_item/view_models/edit_order_item_cubit/edit_order_item_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:order_item/constants/order_item_txt_const.dart';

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

class BuildOrderItemDetails extends StatelessWidget {
  const BuildOrderItemDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderItemSelectionCubit, OrderItemSelectionState>(
      builder: (context, state) {
        if (state is OrderItemSelected) {
          final OrderItemEntity orderItem = state.orderItemEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- OrderItem GrandTotal Info -------
              Text(orderItem.grandTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem DeliveredQuantityGrandTotal Info -------
              Text(orderItem.deliveredQuantityGrandTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem OrderedQuantity Info -------
              Text(orderItem.orderedQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem DeliveredQuantity Info -------
              Text(orderItem.deliveredQuantity.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem TotalPrice Info -------
              Text(orderItem.totalPrice.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem TotalDiscount Info -------
              Text(orderItem.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- OrderItem TotalVat Info -------
              Text(orderItem.totalVat.toString(),
                  style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No orderItem selected.');
        }
      },
    );
  }
}
