import 'package:flutter/material.dart';
import 'package:order_item/domain/entities/order_item_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:order_item/views/widgets/order_item_list_item.dart';

class OrderItemListBuilder extends StatelessWidget {
  const OrderItemListBuilder({super.key, required this.orderItems});

  final List<OrderItemEntity> orderItems;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<OrderItemEntity>(
      listData: orderItems,
      child: (OrderItemEntity orderItem) =>
          OrderItemListItem(orderItem: orderItem),
    );
  }
}
