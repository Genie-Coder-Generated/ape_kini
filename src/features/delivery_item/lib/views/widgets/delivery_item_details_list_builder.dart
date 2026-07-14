import 'package:flutter/material.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:delivery_item/views/widgets/delivery_item_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DeliveryItemDetailsListBuilder extends StatelessWidget {
  const DeliveryItemDetailsListBuilder(
      {super.key, required this.deliveryItems});

  final List<DeliveryItemEntity> deliveryItems;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DeliveryItemEntity>(
      child: Column(
        children: deliveryItems
            .map((DeliveryItemEntity deliveryItem) =>
                DeliveryItemDetailsListItem(deliveryItem: deliveryItem))
            .toList(),
      ),
    );
  }
}
