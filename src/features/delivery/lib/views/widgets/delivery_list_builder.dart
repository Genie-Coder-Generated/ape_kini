import 'package:flutter/material.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:delivery/views/widgets/delivery_list_item.dart';

class DeliveryListBuilder extends StatelessWidget {
  const DeliveryListBuilder({super.key, required this.deliveries});

  final List<DeliveryEntity> deliveries;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DeliveryEntity>(
      listData: deliveries,
      child: (DeliveryEntity delivery) => DeliveryListItem(delivery: delivery),
    );
  }
}
