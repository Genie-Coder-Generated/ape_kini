import 'package:flutter/material.dart';
import 'package:delivery_history/domain/entities/delivery_history_entity.dart';
import 'package:delivery_history/views/widgets/delivery_history_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class DeliveryHistoryDetailsListBuilder extends StatelessWidget {
  const DeliveryHistoryDetailsListBuilder(
      {super.key, required this.deliveryHistories});

  final List<DeliveryHistoryEntity> deliveryHistories;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<DeliveryHistoryEntity>(
      child: Column(
        children: deliveryHistories
            .map((DeliveryHistoryEntity deliveryHistory) =>
                DeliveryHistoryDetailsListItem(
                    deliveryHistory: deliveryHistory))
            .toList(),
      ),
    );
  }
}
