import 'package:data_parser/data_parser.dart';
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

class OrderListItem extends StatelessWidget {
  const OrderListItem({
    super.key,
    required this.order,
  });

  final OrderEntity order;

  @override
  Widget build(BuildContext context) {
    // ToDo! Add Your Required List Item Design
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: Card(
        elevation: 4.0,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(8.0),
        ),
        child: ListTile(
          onTap: () => context
              .read<OrderSelectionCubit>()
              .selectOrder(orderEntity: order),
          contentPadding: const EdgeInsets.all(16.0),
          title: Text(
            order.grandTotal?.toFormattedString() ?? '',
            style: AppTextStyles.titleSmall,
          ),
        ),
      ),
    );
  }
}
