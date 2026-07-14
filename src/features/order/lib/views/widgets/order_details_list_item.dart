import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/view_models/order_selection_cubit/order_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:reusable_image_widget/reusable_image_widget.dart';

class OrderDetailsListItem extends StatelessWidget {
  const OrderDetailsListItem({
    super.key,
    required this.order,
  });

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () =>
          context.read<OrderSelectionCubit>().selectOrder(orderEntity: order),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8.0)),
        child: Padding(
          padding: const EdgeInsets.all(8.0),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      order.grandTotal?.toFormattedString() ?? '',
                      style: AppTextStyles.titleSmall,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
