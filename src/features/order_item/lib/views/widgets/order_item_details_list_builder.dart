import 'package:flutter/material.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:order_item/views/widgets/order_item_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class OrderItemDetailsListBuilder extends StatelessWidget {
  const OrderItemDetailsListBuilder({super.key, required this.orderItems});

  final List<OrderItemEntity> orderItems;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<OrderItemEntity>(
      child: Column(
        children: orderItems
            .map((OrderItemEntity orderItem) =>
                OrderItemDetailsListItem(orderItem: orderItem))
            .toList(),
      ),
    );
  }
}
