import 'package:flutter/material.dart';
import 'package:order/domain/entities/order_entity.dart';
import 'package:order/views/widgets/order_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class OrderDetailsListBuilder extends StatelessWidget {
  const OrderDetailsListBuilder({super.key, required this.orders});

  final List<OrderEntity> orders;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<OrderEntity>(
      child: Column(
        children: orders
            .map((OrderEntity order) => OrderDetailsListItem(order: order))
            .toList(),
      ),
    );
  }
}
