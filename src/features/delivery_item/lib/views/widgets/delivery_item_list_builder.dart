import 'package:flutter/material.dart';
import 'package:delivery_item/domain/entities/delivery_item_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:delivery_item/views/widgets/delivery_item_list_item.dart';

class DeliveryItemListBuilder extends StatelessWidget {
  const DeliveryItemListBuilder({super.key, required this.deliveryItems});

  final List<DeliveryItemEntity> deliveryItems;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DeliveryItemEntity>(
      listData: deliveryItems,
      child: (DeliveryItemEntity deliveryItem) =>
          DeliveryItemListItem(deliveryItem: deliveryItem),
    );
  }
}
