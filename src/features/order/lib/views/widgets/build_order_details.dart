import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';
import 'package:order/view_models/edit_order_cubit/edit_order_cubit.dart';
import 'package:app_style/app_style.dart';
import 'package:app_style/padding_constant.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';
import 'package:state_msg_builder/state_msg_builder.dart';

import 'package:reusable_button/reusable_button.dart';
import 'package:order/constants/order_txt_const.dart';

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

class BuildOrderDetails extends StatelessWidget {
  const BuildOrderDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<OrderSelectionCubit, OrderSelectionState>(
      builder: (context, state) {
        if (state is OrderSelected) {
          final OrderEntity order = state.orderEntity;
          return Column(
            spacing: 16,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // ----- Order GrandTotal Info -------
              Text(order.grandTotal.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Order DeliveryNote Info -------
              Text(order.deliveryNote ?? 'No deliveryNote Available',
                  style: AppTextStyles.titleLarge),

              // ----- Order SubTotal Info -------
              Text(order.subTotal.toString(), style: AppTextStyles.titleLarge),

              // ----- Order TotalDiscount Info -------
              Text(order.totalDiscount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Order TotalVat Info -------
              Text(order.totalVat.toString(), style: AppTextStyles.titleLarge),

              // ----- Order DeliveryCharge Info -------
              Text(order.deliveryCharge.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Order PaidAmount Info -------
              Text(order.paidAmount.toString(),
                  style: AppTextStyles.titleLarge),

              // ----- Order DueAmount Info -------
              Text(order.dueAmount.toString(), style: AppTextStyles.titleLarge),
            ],
          );
        } else {
          return const StateMessageBuilder(title: 'No order selected.');
        }
      },
    );
  }
}
