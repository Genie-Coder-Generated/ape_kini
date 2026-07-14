import 'package:flutter/material.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:delivery_history/views/widgets/delivery_history_list_item.dart';

class DeliveryHistoryListBuilder extends StatelessWidget {
  const DeliveryHistoryListBuilder(
      {super.key, required this.deliveryHistories});

  final List<DeliveryHistoryEntity> deliveryHistories;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<DeliveryHistoryEntity>(
      listData: deliveryHistories,
      child: (DeliveryHistoryEntity deliveryHistory) =>
          DeliveryHistoryListItem(deliveryHistory: deliveryHistory),
    );
  }
}
