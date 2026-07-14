import 'package:flutter/material.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:subscription/views/widgets/subscription_details_list_item.dart';
import 'package:reusable_list_view/reusable_list_view.dart';

class SubscriptionDetailsListBuilder extends StatelessWidget {
  const SubscriptionDetailsListBuilder(
      {super.key, required this.subscriptions});

  final List<SubscriptionEntity> subscriptions;

  @override
  Widget build(BuildContext context) {
    return AppSingleChildScrollViewWithScrollController<SubscriptionEntity>(
      child: Column(
        children: subscriptions
            .map((SubscriptionEntity subscription) =>
                SubscriptionDetailsListItem(subscription: subscription))
            .toList(),
      ),
    );
  }
}
