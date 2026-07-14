import 'package:flutter/material.dart';
import 'package:delivery/domain/entities/delivery_entity.dart';
import 'package:delivery/views/widgets/delivery_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DeliveryDetailsListBuilder extends StatelessWidget {
  const DeliveryDetailsListBuilder({super.key, required this.deliveries});

  final List<DeliveryEntity> deliveries;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DeliveryEntity>(
      child: Column(
        children: deliveries
            .map((DeliveryEntity delivery) =>
                DeliveryDetailsListItem(delivery: delivery))
            .toList(),
      ),
    );
  }
}
