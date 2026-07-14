import 'package:flutter/material.dart';
import 'package:subscription/domain/entities/subscription_entity.dart';
import 'package:reusable_list_view/reusable_list_view.dart';
import 'package:subscription/views/widgets/subscription_list_item.dart';

class SubscriptionListBuilder extends StatelessWidget {
  const SubscriptionListBuilder({super.key, required this.subscriptions});

  final List<SubscriptionEntity> subscriptions;

  @override
  Widget build(BuildContext context) {
    return AppListViewBuilder<SubscriptionEntity>(
      listData: subscriptions,
      child: (SubscriptionEntity subscription) =>
          SubscriptionListItem(subscription: subscription),
    );
  }
}
