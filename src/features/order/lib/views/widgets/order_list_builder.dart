import 'package:flutter/material.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:order/views/widgets/order_list_item.dart';

class OrderListBuilder extends StatelessWidget {
  const OrderListBuilder({super.key, required this.orders});

  final List<OrderEntity> orders;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<OrderEntity>(
      listData: orders,
      child: (OrderEntity order) => OrderListItem(order: order),
    );
  }
}
