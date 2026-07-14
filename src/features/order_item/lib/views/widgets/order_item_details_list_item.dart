import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/view_models/order_item_selection_cubit/order_item_selection_cubit.dart';
import 'package:app_style/app_style.dart';

import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:data_parser/data_parser.dart';
import 'package:date_time_converter/extensions/time_ago_extension.dart';
import 'package:data_parser/data_parser.dart';

class OrderItemDetailsListItem extends StatelessWidget {
  const OrderItemDetailsListItem({
    super.key,
    required this.orderItem,
  });

  final OrderItemEntity orderItem;

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => context
          .read<OrderItemSelectionCubit>()
          .selectOrderItem(orderItemEntity: orderItem),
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
                  children: [],
                ),
              ),
              Text(
                orderItem.grandTotal?.toFormattedString() ?? '',
                style: AppTextStyles.caption,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
